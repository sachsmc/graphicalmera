library(meraconstraints)
library(caugi)
# A UI that appears at the top of the Shiny app web interface, just beneath the title.
# Contains two paragraphs of instructional text.
#' Generate HTML for a UI displaying instructional text on method and usage.
#' @return HTML code for a UI with text.
#' @examples
#' helptextUI()
helptextUI <- function(id) {
  ns <- NS(id)
  
  fluidRow(
    id = ns("helptext"),
    column(
      width = 10,
      h3("How does this work?"),
      helpText(
    "The first step is to draw a graph", 
        ", once you press 'Analyze the graph', it will read it into R and provide the caugi code to use. "
      )
    ),
    column(
      width = 10,
      h3("Getting started"),
      helpText(
        strong("To add new variables/nodes:"), "Hold shift and click where you want the node, then type a name for the node. Choose a short name, starting with a letter.", 
        br(), 
        strong("To draw a directed edge connecting two nodes."), "Hold shift, and use the mouse to click and drag from the first node to the second.", 
        br(),
        strong("Click on a node to select it, it will turn salmon colored."),
        br(),
        strong("If you made a mistake,"), "select a node and press 'd' to remove.",
        br(),
        strong("Select a node, then use the keyboard to mark it with special information (optional):"), 
        br(),
        "- press 'u' to mark it as unobserved/latent", 
        br(),
        
        "- select a node and press a digit to set that number of possible categorical values (all variables default to binary), or press 'c' and enter a number into the prompt.",
        br()
      )
    )
  )
}

# A UI for drawing an appropriate DAG. Appears just beneath helptextUI.
# Divided into a left side and a right side.
#' Generate HTML for a UI for GUI digraph input.
#' @return HTML code for a UI for digraph input.
#' @examples
#' dagUI()
dagUI <- function() {
  fluidRow(
    column(width = 2, tagList(
      tags$div(
        id = "llegend",
        
        tags$h3(
          onclick = "displayToggle('variable')",
          tags$img(src = "images/arrow-down.png", alt = "", id = "a_variable"),
          "Variable"
        ),
        
        tags$div(
          id = "variable",
          style = "display:block",
          
          tags$form(
            autocomplete = "off",
            
            tags$p(
              tags$span(id = "variable_label", style = "font-weight:bold")
            ),
            
            
            tags$p(
              tags$input(type = "checkbox", id = "variable_unobserved", checked = "checked",
                         onclick = "GUI.set_variable_status('latentNode',this.checked)"),
              tags$label(`for` = "variable_unobserved", "unobserved")
            ),
            
            tags$p(
              tags$input(type = "number", id = "variable_nvals", value = 2, min = 2, max = 9,
                         onchange = "GUI.set_nvals('nvalsNode',this.value)"),
              tags$label(`for` = "variable_nvals", "nvals")
            ),
            
            tags$input(type = "hidden", id = "variable_id", value = ""),
            
            tags$p(
              tags$button(type = "button",
                          onclick = "DAGittyControl.deleteVertex(document.getElementById('variable_id').value)",
                          "delete"),
              tags$button(type = "button",
                          onclick = "DAGittyControl.getView().renameVertexDialog(document.getElementById('variable_id').value)",
                          "rename")
            )
          ) # end form
        ), # end variable div
        
        
        tags$h3(
          onclick = "displayToggle('legend')",
          tags$img(src = "images/arrow-down.png", alt = "", id = "a_legend"),
          "Legend"
        ),
        tags$div(
          id = "legend",
          style = "display:block",
          
          tags$p(
            tags$img(id = "lilatentnode", src = "images/legend/original/latentnode.png", alt = ""),
            "unobserved (latent)"
          ),
          tags$p(
            tags$img(id = "liother", src = "images/legend/original/other.png", alt = ""),
            "other variable"
          )
        ), 
        tags$div(
        id = "model_data",
        style = "display:block",
        tags$textarea(
          rows="10", cols="35", id="adj_matrix", `data-update-on` = "change",
          onkeydown="if(this.value != Model.dag_model_text_data){ displayShow('model_refresh');this.style.backgroundColor='#fec'; }"
        ), tags$label(`for`= "adj_matrix")
        )
      )# end llegend div
    )), # end aside),
    column(width = 10, 
 tagList(
   
   tags$ul(
     id = "menu",
     
     tags$li(
       tags$a("Model", href = "javascript:void(0)", id = "menu_model_title"),
       tags$ul(
         id = "menu_model",
         style = "z-Index:15",
         tags$li(
           tags$a("New model", href = "#", onclick = "newModel();displayHide('menu_model')")
         ),
         tags$li(
           tags$a("Export LaTeX code", href = "#", onclick = "exportTikzCode();displayHide('menu_model')")
         )
       )
     ),
     
     tags$li(
       tags$a("Examples", href = "javascript:void(0)", id = "menu_examples_title"),
       tags$ul(
         id = "menu_examples",
         style = "z-Index:14",
         # keep original script that writes the example <li> items
         tags$script(HTML(
           'for( var i = 0 ; i < examples.length ; i++ ){
             document.write( "<li><a href=\\"#\\" onclick=\\"loadExample("+i+");displayHide(\\\'menu_examples\\\')\\">"+examples[i].l+"</a></li>" );
           }'
         ))
       )
     ),
     
     tags$li(
       tags$a("How to ...", href = "javascript:void(0)", id = "menu_howto_title"),
       tags$ul(
         id = "menu_howto",
         style = "z-Index:13",
         tags$li(tags$a("Add a variable", href = "#", onclick = "how('To add a new variable, click/tap on the canvas.')")),
         tags$li(tags$a("Rename a variable", href = "#", onclick = "how('To rename a variable, click/tap it and click/tap &quot;rename&quot; in the &quot;variable&quot; tab, or move the mouse over it and press the &quot;r&quot; key on your keyboard.')")),
         tags$li(tags$a("Add a connection", href = "#", onclick = "how('To add a new connection, click/tap on the start variable and then on the end variable.')")),
         tags$li(tags$a("Delete a variable", href = "#", onclick = "how('To delete a variable, click/tap it and then clik/tap &quot;delete&quot; in the &quot;variable&quot; tab, or move the mouse over it and press the &quot;delete&quot; or the &quot;d&quot; key on your keyboard.')")),
         tags$li(tags$a("Delete a connection", href = "#", onclick = "how('To delete a connection, click/tap on the start variable and then on the end variable.')")),
         tags$li(tags$a("Save a model", href = "#", onclick = "how('To save the model, copy-paste the content of the &quot;model code&quot; into your favourite text editor (e.g. &quot;Word&quot).')")),
         tags$li(tags$a("Set exposure variable", href = "#", onclick = "how('To set the exposure variable, click/tap it and check &quot;exposure&quot; in the &quot;variable&quot; tab, or move the mouse over it and press the &quot;e&quot; key on your keyboard.')")),
         tags$li(tags$a("Set outcome variable", href = "#", onclick = "how('To set the outcome variable, click/tap it and check &quot;outcome&quot; in the &quot;variable&quot; tab, or move the mouse over it and press the &quot;o&quot; key on your keyboard.')")),
         tags$li(tags$a("Adjust for variable", href = "#", onclick = "how('To toggle adjustment for a variable, click/tap it and check &quot;adjusted&quot; in the &quot;variable&quot; tab, or move the mouse over it and press the &quot;a&quot; key on your keyboard.')")),
         tags$li(tags$a("Define a selection variable", href = "#", onclick = "how('To toggle selection status for a variable, click/tap it and check &quot;selected&quot; in the &quot;variable&quot; tab, or move the mouse over it and press the &quot;s&quot; key on your keyboard.')")),
         tags$li(tags$a("Make a variable unobserved (latent)", href = "#", onclick = "how('To toggle observed status for a variable, click/tap it and check &quot;unobserved&quot; in the &quot;variable&quot; tab, or move the mouse over it and press the &quot;u&quot; key on your keyboard.')"))
       )
     ),
     
     tags$li(
       tags$a("Layout", href = "javascript:void(0)", id = "menu_layout_title"),
       tags$ul(
         id = "menu_layout",
         style = "z-Index:12",
         tags$li(
           tags$a("Generate layout automatically", href = "#", onclick = "generateSpringLayout();displayHide('menu_layout');return false")
         )
       )
     ),
     
     # final empty li
     tags$li(style = "float:none; overflow: hidden; border-right: none;", " ")
   ),
   tags$main(
        tags$div(
          id = "canvas", class="dagitty", `data-mutable`="true", 
          'X [pos=\"-2.200,-1.520\"]
Y [pos=\"1.400,-1.460\"]
U [unobserved, pos=\".800,1.460\"]
X -> Y
U -> Y
U -> X'
        ),
        tags$br()
      )
 )))
}

# Removes certain UI elements once the 'analyze' button is pressed.
#' Dynamically remove parts of the UI after clicking the 'analyze' action button. 
remove_oldUI <- function() {
  if (!isRunning()) {
    return(NULL)
  }
  removeUI(selector = "#myplot")
  removeUI(selector = "#mera")
  removeUI(selector = "#mycode")
  removeUI(selector = "#toast")
  removeUI(selector = "#nvalsModal")
}

# Opens a UI to display the plot of the augmented DAG once the 'analyze' button is pressed.
#' Dynamically open a new UI to display a plot of the DAG to be optimized over.
#' @param id A Shiny module identifier. Should match that of \code{plotServer}.
plotUI <- function(id) {
  if (!isRunning()) {
    return(NULL)
  }
  insertUI(
    selector = "#analyze",
    where = "afterEnd",
    ui = tags$div(
      id = "myplot",
      plotOutput(
        outputId = NS(
          namespace = id,
          id = "myplot"
        )
      )
    )
  )
}

meraUI <- function(id) {
  if (!isRunning()) {
    return(NULL)
  }
  insertUI(
    selector = "#myplot",
    where = "afterEnd",
    ui = tags$div(
      id = "mera",
      verbatimTextOutput(
        outputId = NS(
          namespace = id,
          id = "mera"
        )
      )
    )
  )
}


meraServer <- function(id, graphres) {
  moduleServer(
    id = id,
    module = function(input, output, session) {
      output$mera <- renderPrint(meraconstraints(graphres))
    }
  )
}

codeUI <- function(id) {
  if (!isRunning()) {
    return(NULL)
  }
  insertUI(
    selector = "#mera",
    where = "afterEnd",
    ui = tags$div(
      id = "mycode",
      verbatimTextOutput(
        outputId = NS(
          namespace = id,
          id = "mycode"
        )
      )
    )
  )
}

codeServer <- function(id, graphres) {
  moduleServer(
    id = id,
    module = function(input, output, session) {
      
      obsv <- subset(graphres$nodes_data, latent == FALSE)
      nvtext <- paste0("c(", paste(paste0(obsv$name, " = ", obsv$nvals), collapse = ", "), ")")
      
      output$mycode <- renderText(
        sprintf("## copy and paste this code into R to reproduce the results\n
library(meraconstraints)
mymodel <- dhvm(caugi_deserialize('\n%s\n'),
  latent.variables = %s, 
  nvals = %s)
meraconstraints(mymodel)
", caugi_serialize(graphres$caugi_graph), 
                paste("c(", paste(paste0("\"", subset(graphres$nodes_data, latent == TRUE)$name, "\""), collapse = ", "), ")"), 
                nvtext
                )
        )
    }
  )
}


# A server function that renders the plot of the augmented DAG in plotUI.
# Takes an 'igraph' object 'graphres' as argument, which may be an empty graph.
#' A Shiny module server to go with \code{plotUI}.
#' Renders to \code{plotUI} a plot of the DAG of the causal problem.
#' @param id A Shiny module identifier. Should match that of \code{plotUI}.
#' @param graphres An \code{igraph} object representing the DAG.
plotServer <- function(id, graphres) {
  moduleServer(
    id = id,
    module = function(input, output, session) {
      output$myplot <- renderPlot(plot(graphres))
    }
  )
}


# Utility functions

#' Construct a data-frame encoding a digraph from GUI input.
#' @param myin Digraph input from GUI.
#' @return A data frame encoding the digraph.
edges_from_input <- function(myin) {
    if (length(myin$nodedata) == 0 | length(myin$edgedata) == 0) {
        return(NULL)
    }
    
  noded <- do.call(rbind.data.frame, myin$nodedata)
  noded$nvals <- as.numeric(noded$nvals)
  
  latent <- subset(noded, latent == TRUE)$name
  nvals <- setNames(subset(noded, latent == FALSE)$nvals, 
                    subset(noded, latent == FALSE)$name)
  
  edged <- do.call(rbind.data.frame, myin$edgedata)
  edged$edge <- "-->"
  
  ## add in any 
  
  list(nodes = noded$name, edgedf = edged, latent = latent, nvals = nvals)
  
  
}

#' Construct an igraph-object encoding a digraph from a data frame.
#' @param edges A data frame encoding a digraph, as output by edges_from_input.
#' @return An igraph object encoding the digraph.
graphres_from_edges <- function(edges) {
    if (is.null(edges)) {
        empty_graphres <- caugi()
        return(empty_graphres)
    }
  
   
    dhvm(caugi(nodes = edges$nodes, edges_df = edges$edgedf), 
         latent.pattern = "", latent.variables = edges$latent, nvals = edges$nvals)
}

