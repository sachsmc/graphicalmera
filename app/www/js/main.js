/* DAGitty - a browser-based software for causal modelling and analysis
*   Copyright (C) 2010-2022 Johannes Textor
* 
*   This program is free software; you can redistribute it and/or
*   modify it under the terms of the GNU General Public License
*   as published by the Free Software Foundation; either version 2
*   of the License, or (at your option) any later version.
* 
*   This program is distributed in the hope that it will be useful,
*   but WITHOUT ANY WARRANTY; without even the implied warranty of
*   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
*   GNU General Public License for more details.
* 
*   You should have received a copy of the GNU General Public License
*   along with this program; if not, write to the Free Software
*   Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA. */

var GUI = {
	refresh_variable_status : function(){
		var vid = document.getElementById("variable_id").value
		var vv = Model.dag.getVertex( vid )
		document.getElementById("variable_label").innerText = vid
		document.getElementById("variable_unobserved").checked = Model.dag.isLatentNode( vid )
		document.getElementById("variable_nvals").value = vv ? vv.nvals : 2
	},
	set_nvals : function(n, stat) {
	  var vid = document.getElementById("variable_id").value
	  DAGittyControl && DAGittyControl.setVertexNvals( vid, stat )
	},
	set_variable_status : function( n, stat ){
		var vid = document.getElementById("variable_id").value
		if( stat ){
			DAGittyControl && DAGittyControl.setVertexProperty( vid, n )
		} else {
			DAGittyControl && DAGittyControl.unsetVertexProperty( vid, n )
		}
	}
};


/**
 * Some convenience functions.
 * 
 **/

function displayArrow( id, on ){
	if( document.getElementById("a_"+id) ){
		document.getElementById("a_"+id).src =  "images/arrow-" + (on?"down":"right") + ".png";
	}
}
function displayShow( id ){
	var e = document.getElementById(id);
	if( !e ){ 
		return;
	}
	if( e.tagName == "SPAN" ){
		e.style.display = "inline";
	} else {
		e.style.display = "block";
	}
	displayArrow( id, true );
}
function displayHide( id ){
	var e = document.getElementById(id);
	if( !e ){ 
		return;
	}
	e.style.display = "none";
	displayArrow( id, false );
}
function displayToggle( id ){
	var on = true;
	if( document.getElementById(id).style.display == "block" ){
		document.getElementById(id).style.display = "none";
		on = false;
	} else {
		document.getElementById(id).style.display = "block";
	}
	displayArrow( id, on );
}

function menuToggle( id ){
	for( var i = 0 ; i < GUI.menus.length ; i ++ ){
		if( GUI.menus[i] != id ){
			displayHide( "menu_"+GUI.menus[i] )
		} else {
			displayToggle( "menu_"+id )
		}
	}
}

function msg( t ){
	DAGittyControl.getView().openAlertDialog( t );
}

function how( t ){
	msg( t );
	displayHide('menu_howto')
}

function exportTikzCode(){
	DAGittyControl.getView().openHTMLDialog( 
		"<textarea style=\"width:80%\" rows=\"10\">"+
		"% This code uses the tikz package\n"+
		"\\begin{tikzpicture}\n"+
		 GraphSerializer.toTikz( Model.dag, 3 ) +
		"\\end{tikzpicture}"+
		"</textarea>", "OK"
	)
}

function loadDAGFromTextData(){
	Model.dag = GraphParser.parseGuess( document.getElementById("adj_matrix").value );
	if( !Model.dag.hasCompleteLayout() ){
		var layouter = new GraphLayouter.Spring( Model.dag );
		layouter.layout();
	}
	DAGittyControl.setGraph( Model.dag  );
	displayHide("model_refresh");
	document.getElementById("adj_matrix").style.backgroundColor="#fff";
}

function generateSpringLayout(){
	var layouter = new GraphLayouter.Spring( Model.dag );
	_.each(Model.dag.edges,function(e){delete e["layout_pos_x"];delete e["layout_pos_y"]})
	layouter.layout();
	DAGittyControl.setGraph( Model.dag ); // trigges to refresh the rendering
};

function loadExample( nr ){
	nr = parseInt( nr )
	if( examples[nr].d ){
		document.getElementById("adj_matrix").value = examples[nr].d 
	} else {
		document.getElementById("adj_matrix").value = 
			examples[nr].v+"\n\n"+examples[nr].e;
	}
	loadDAGFromTextData();
}

function newModel(){
	document.getElementById("adj_matrix").value = 'dag { bb="0,0,1,1" }'
	loadDAGFromTextData();
}
