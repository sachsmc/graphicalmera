var redraw;
	var renderer;
	var layouter;
	var height = 1000;
	var width = 600;
	var mouse_on_canvas;
	var resize_timeout;
	var mouse_x = 0;
	var mouse_y = 0;

	var Model = {
		dag : null, 
		dag_active_bias_graph : null,
		dag_ancestor_moral_graph : null,
		dag_ancestor_pair_graph : null,
		dag_model_text_data : null
	};

	var DAGittyControl;

//	function initialize(){


		DAGitty.setup({autofocus:true});
		DAGittyControl = DAGitty.controllers[0];
		
		GUI.menus = ["model","examples","howto","layout"]
		_.each(GUI.menus,function(t){
			document.getElementById("menu_"+t+"_title").addEventListener( 'click', 
				function(){menuToggle(t)} );
		});
		
		DAGittyControl.observe( 'graphchange',
			function(g){
				Model.dag = g;
				document.getElementById("adj_matrix").value = g.toString();
				// if previously highlighted variable no longer exists, fold up this menu
				if( !g.getVertex(document.getElementById("variable_id").value) ){
					document.getElementById("variable_id").value = ''
				}
				displayGeneralInfo()
				GUI.refresh_variable_status()
				$("#adj_matrix").trigger("graphChange")
				
		//		var saveEdges = [];
     //  g.edges.forEach(function(val, i){
     //    var width = svg.attr("width");
     //  saveEdges.push({id: val.source.id + '.' + val.target.id, source: val.source.title, target: val.target.title, 
     //      sourceLatent: val.source.latent, targetLatent: val.target.latent, 
     //      sourceNvals: val.source.nvals, targetNvals: val.target.nvals,
     //      sourceX: val.source.x, sourceY: val.source.y, 
     //      targetX: val.target.x, targetY: val.target.y
     //    });
     //  });
    
    
  
			}
		);
		
		DAGittyControl.observe( 'graphlayoutchange',
			function(g){
				document.getElementById("adj_matrix").value = g.toString();
			}
		);

		DAGittyControl.observe( 'vertex_marked',
			function( v ){
				if( v ){
					displayShow( 'variable' )
					document.getElementById("variable_id").value = v.id
					GUI.refresh_variable_status()
				} else {
					if( !Model.dag.getVertex(document.getElementById("variable_id").value) ){
						displayHide( 'variable' )
					}
				}
			}
		);

		var getid = (function(){
			var regexS = "[\\?&]id=([^&#]*)";
			var regex = new RegExp(regexS);
			var results = regex.exec(window.location.search);
			if(results == null)
				return "";
			else
				return decodeURIComponent(results[1].replace(/\+/g, " "));
		})();

		if( getid ){
			// load user-supplied model
			loadOnline( "dagitty.net/m"+getid );
		} else {
			DAGittyControl.graphChanged();
		}

		document.onkeydown = function(e){
			if( e.keyCode == 27 ){
				DAGittyControl.getView().getImplementation().stopMousemove()
				DAGittyControl.getView().closeDialog()
			}
		}
		
		$("#adj_matrix").on("graphChange", function(){console.log(Model.dag.toString())})
		
		var binding = new Shiny.InputBinding();

$.extend(binding, {

  find: function(scope) {
    return $(scope).find("#adj_matrix");

  },

 

  getValue: function(el) {
    
    var saveEdges = [];
      Model.dag.edges.forEach(function(val, i){
        saveEdges.push({
          from: val.v1.id, to: val.v2.id
        });
      });
    var saveNodes = []; 
    
    var nodes = Model.dag.vertices.keys()
    var nvals = nodes.forEach(function(v, i) {
      saveNodes.push({
        name: v,
        nvals: Model.dag.getVertex(v).nvals,
        latent: Model.dag.isLatentNode(v)
    });});
    
     return {nodedata: saveNodes, edgedata: saveEdges}
    
  },

  subscribe: function(el, callback) {
    
    	$("#adj_matrix").on("graphChange", function(event) {
    	  console.log(el)
    	  callback();
    	  })
  }

});

// step iii
Shiny.inputBindings.register(binding);
DAGitty.controllers[0].getView().resize(); 

		//$(document).on("shiny:connected", function(){ Shiny.version })
//	}
//	window.onload = initialize;
	
	
