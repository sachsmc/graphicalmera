function(input, output, session) {
    
       ########################## Causal diagram input ##########################
    
    # Read directed graph input from GUI.
    # IN: input$edges
    # OUT: A data frame encoding a digraph with attributes.
    edgeList <- reactive({
      edges_from_input(input$adj_matrix)
    })
    
    # Construct igraph object from input.
    # IN: edgeList()
    # OUT: An igraph object encoding a digraph with attributes.
    igraphFromList <- reactive({
        edges <- edgeList()
        graphres_from_edges(edges = edges)
    })
    
    # Monitor restrictions for digraph.
    # IN: igraphFromList()
    observe({
        graphres <- igraphFromList()
        #print(graphres)
        graphres
    })
    
    # Monitor "endbtn" action button ("Exit and return graph object").
    # IN: input$endbtn and igraphFromList()
    observeEvent(eventExpr = input$endbtn,
                 handlerExpr = {
                   
                     graphres <- igraphFromList()
                     # Check conditions and return igraph object to R:
                     stopApp(returnValue = graphres)
                 })
    
    # Monitor "analyze" action button ("Analyze the graph").
    # IN: input$analyze and igraphFromList()
    observeEvent(eventExpr = input$analyze,
                 handlerExpr = {
                     remove_oldUI()
                     graphres <- igraphFromList()
                     # Check conditions and plot igraph object in Shiny:
                     plotUI(id = "dagplot")
                     plotServer(id = "dagplot",
                               graphres = graphres)
                     meraUI(id = "dagmera")
                     meraServer(id = "dagmera", 
                                graphres= graphres)
                     codeUI(id = "dagcode")
                     codeServer(id = "dagcode",
                                graphres= graphres)
                         
                     
                 })
    
    
    observeEvent(eventExpr = input$ivex,
                 handlerExpr = {
                   remove_oldUI()
                   graphres <- dhvm(caugi(Z %-->% X %-->% Y, U %-->% X + Y))
                   # Check conditions and plot igraph object in Shiny:
                   plotUI(id = "dagplot")
                   plotServer(id = "dagplot",
                              graphres = graphres)
                   meraUI(id = "dagmera")
                   meraServer(id = "dagmera", 
                              graphres= graphres)
                   codeUI(id = "dagcode")
                   codeServer(id = "dagcode",
                              graphres= graphres)
                   
                   
                 })
   
}
