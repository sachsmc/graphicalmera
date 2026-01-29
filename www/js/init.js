	var Model = {
		dag : null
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

		DAGittyControl.graphChanged();

		document.onkeydown = function(e){
			if( e.keyCode == 27 ){
				DAGittyControl.getView().getImplementation().stopMousemove()
				DAGittyControl.getView().closeDialog()
			}
		}
		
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
	
	
