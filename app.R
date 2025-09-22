# Nifty 50 Stock Dashboard
# Complete R Shiny App using quantmod for real-time and historical stock data

# Load required libraries
library(shiny)
library(quantmod)
library(shinydashboard)
library(DT)
library(plotly)

# Define comprehensive list of Nifty 50 companies with their Yahoo Finance symbols
nifty_50_stocks <- c(
  "Adani Enterprises" = "ADANIENT.NS",
  "Adani Ports" = "ADANIPORTS.NS",
  "Apollo Hospitals" = "APOLLOHOSP.NS",
  "Asian Paints" = "ASIANPAINT.NS",
  "Axis Bank" = "AXISBANK.NS",
  "Bajaj Auto" = "BAJAJ-AUTO.NS",
  "Bajaj Finance" = "BAJFINANCE.NS",
  "Bajaj Finserv" = "BAJAJFINSV.NS",
  "Bharti Airtel" = "BHARTIARTL.NS",
  "BPCL" = "BPCL.NS",
  "Britannia Industries" = "BRITANNIA.NS",
  "Cipla" = "CIPLA.NS",
  "Coal India" = "COALINDIA.NS",
  "Divis Labs" = "DIVISLAB.NS",
  "Dr Reddys Labs" = "DRREDDY.NS",
  "Eicher Motors" = "EICHERMOT.NS",
  "Grasim Industries" = "GRASIM.NS",
  "HCL Technologies" = "HCLTECH.NS",
  "HDFC Bank" = "HDFCBANK.NS",
  "HDFC Life" = "HDFCLIFE.NS",
  "Hero MotoCorp" = "HEROMOTOCO.NS",
  "Hindalco Industries" = "HINDALCO.NS",
  "Hindustan Unilever" = "HINDUNILVR.NS",
  "ICICI Bank" = "ICICIBANK.NS",
  "IndusInd Bank" = "INDUSINDBK.NS",
  "Infosys" = "INFY.NS",
  "ITC" = "ITC.NS",
  "JSW Steel" = "JSWSTEEL.NS",
  "Kotak Mahindra Bank" = "KOTAKBANK.NS",
  "Larsen & Toubro" = "LT.NS",
  "Mahindra & Mahindra" = "M&M.NS",
  "Maruti Suzuki" = "MARUTI.NS",
  "Nestle India" = "NESTLEIND.NS",
  "NTPC" = "NTPC.NS",
  "ONGC" = "ONGC.NS",
  "Power Grid Corp" = "POWERGRID.NS",
  "Reliance Industries" = "RELIANCE.NS",
  "SBI Life Insurance" = "SBILIFE.NS",
  "State Bank of India" = "SBIN.NS",
  "Sun Pharma" = "SUNPHARMA.NS",
  "Tata Consumer Products" = "TATACONSUM.NS",
  "Tata Motors" = "TATAMOTORS.NS",
  "Tata Steel" = "TATASTEEL.NS",
  "TCS" = "TCS.NS",
  "Tech Mahindra" = "TECHM.NS",
  "Titan Company" = "TITAN.NS",
  "UPL Limited" = "UPL.NS",
  "UltraTech Cement" = "ULTRACEMCO.NS",
  "Wipro" = "WIPRO.NS"
)

# Define UI
ui <- dashboardPage(
  
  # Dashboard Header
  dashboardHeader(title = "Nifty 50 Stock Dashboard"),
  
  # Dashboard Sidebar
  dashboardSidebar(
    sidebarMenu(
      menuItem("Stock Analysis", tabName = "stock_analysis", icon = icon("chart-line")),
      menuItem("Stock Comparison", tabName = "comparison", icon = icon("balance-scale")),
      menuItem("Market Summary", tabName = "summary", icon = icon("table"))
    )
  ),
  
  # Dashboard Body
  dashboardBody(
    tabItems(
      
      # First tab: Stock Analysis
      tabItem(tabName = "stock_analysis",
        fluidRow(
          # Input controls
          box(
            title = "Controls", status = "primary", solidHeader = TRUE, width = 12,
            column(4,
              selectizeInput(
                inputId = "stock_symbol",
                label = "Select Company:",
                choices = nifty_50_stocks,
                selected = "RELIANCE.NS",
                options = list(placeholder = "Type to search...")
              )
            ),
            column(4,
              dateRangeInput(
                inputId = "date_range",
                label = "Select Date Range:",
                start = Sys.Date() - 365,
                end = Sys.Date(),
                min = "2000-01-01",
                max = Sys.Date()
              )
            ),
            column(4,
              br(),
              actionButton("refresh_data", "Refresh Data", class = "btn-primary")
            )
          )
        ),
        
        fluidRow(
          # Stock price chart
          box(
            title = "Stock Price Chart", status = "info", solidHeader = TRUE, width = 8,
            plotOutput("stock_plot", height = "500px")
          ),
          
          # Key metrics
          box(
            title = "Key Metrics", status = "success", solidHeader = TRUE, width = 4,
            valueBoxOutput("current_price", width = 12),
            valueBoxOutput("price_change", width = 12),
            valueBoxOutput("volume", width = 12)
          )
        ),
        
        fluidRow(
          # Data table
          box(
            title = "Historical Data", status = "warning", solidHeader = TRUE, width = 12,
            DT::dataTableOutput("stock_table")
          )
        )
      ),
      
      # Second tab: Stock Comparison
      tabItem(tabName = "comparison",
        fluidRow(
          box(
            title = "Compare Stocks", status = "primary", solidHeader = TRUE, width = 12,
            column(4,
              selectizeInput(
                inputId = "stock1",
                label = "Select First Stock:",
                choices = nifty_50_stocks,
                selected = "RELIANCE.NS"
              )
            ),
            column(4,
              selectizeInput(
                inputId = "stock2",
                label = "Select Second Stock:",
                choices = nifty_50_stocks,
                selected = "TCS.NS"
              )
            ),
            column(4,
              dateRangeInput(
                inputId = "comparison_date_range",
                label = "Date Range:",
                start = Sys.Date() - 180,
                end = Sys.Date()
              )
            )
          )
        ),
        
        fluidRow(
          box(
            title = "Price Comparison", status = "info", solidHeader = TRUE, width = 12,
            plotlyOutput("comparison_plot", height = "500px")
          )
        )
      ),
      
      # Third tab: Market Summary
      tabItem(tabName = "summary",
        fluidRow(
          box(
            title = "Nifty 50 Market Overview", status = "primary", solidHeader = TRUE, width = 12,
            p("Select stocks to view their current performance:"),
            selectizeInput(
              inputId = "summary_stocks",
              label = "Select Stocks for Summary:",
              choices = nifty_50_stocks,
              selected = c("RELIANCE.NS", "TCS.NS", "HDFCBANK.NS", "INFY.NS", "ICICIBANK.NS"),
              multiple = TRUE,
              options = list(maxItems = 10)
            )
          )
        ),
        
        fluidRow(
          box(
            title = "Market Summary Table", status = "success", solidHeader = TRUE, width = 12,
            DT::dataTableOutput("summary_table")
          )
        )
      )
    )
  )
)

# Define Server Logic
server <- function(input, output, session) {
  
  # Reactive function to get stock data
  get_stock_data <- reactive({
    input$refresh_data  # Trigger refresh when button is clicked
    
    withProgress(message = 'Fetching stock data...', {
      tryCatch({
        data <- getSymbols(
          input$stock_symbol,
          src = "yahoo",
          from = input$date_range[1],
          to = input$date_range[2],
          auto.assign = FALSE
        )
        return(data)
      }, error = function(e) {
        showNotification("Error fetching data. Please try again.", type = "error")
        return(NULL)
      })
    })
  })
  
  # Stock price plot
  output$stock_plot <- renderPlot({
    stock_data <- get_stock_data()
    
    if (is.null(stock_data)) {
      plot.new()
      text(0.5, 0.5, "No data available", cex = 2)
      return()
    }
    
    company_name <- names(nifty_50_stocks[nifty_50_stocks == input$stock_symbol])
    
    chartSeries(
      stock_data,
      name = company_name,
      theme = chartTheme("white"),
      type = "candlesticks",
      up.col = "darkgreen",
      dn.col = "darkred",
      subset = paste0(input$date_range[1], "::", input$date_range[2])
    )
    
    # Add volume
    addVo()
    
    # Add moving averages
    addSMA(n = 20, col = "blue")
    addSMA(n = 50, col = "red")
  })
  
  # Current price value box
  output$current_price <- renderValueBox({
    stock_data <- get_stock_data()
    
    if (is.null(stock_data)) {
      price <- "N/A"
    } else {
      price <- round(as.numeric(Cl(stock_data)[nrow(stock_data)]), 2)
    }
    
    valueBox(
      value = paste("₹", price),
      subtitle = "Current Price",
      icon = icon("rupee-sign"),
      color = "blue"
    )
  })
  
  # Price change value box
  output$price_change <- renderValueBox({
    stock_data <- get_stock_data()
    
    if (is.null(stock_data) || nrow(stock_data) < 2) {
      change <- "N/A"
      color <- "yellow"
    } else {
      current <- as.numeric(Cl(stock_data)[nrow(stock_data)])
      previous <- as.numeric(Cl(stock_data)[nrow(stock_data)-1])
      change <- round(current - previous, 2)
      color <- if (change >= 0) "green" else "red"
      change <- paste(if (change >= 0) "+" else "", change)
    }
    
    valueBox(
      value = paste("₹", change),
      subtitle = "Daily Change",
      icon = icon("arrow-up"),
      color = color
    )
  })
  
  # Volume value box
  output$volume <- renderValueBox({
    stock_data <- get_stock_data()
    
    if (is.null(stock_data)) {
      volume <- "N/A"
    } else {
      volume <- format(as.numeric(Vo(stock_data)[nrow(stock_data)]), big.mark = ",", scientific = FALSE)
    }
    
    valueBox(
      value = volume,
      subtitle = "Volume",
      icon = icon("chart-bar"),
      color = "purple"
    )
  })
  
  # Stock data table
  output$stock_table <- DT::renderDataTable({
    stock_data <- get_stock_data()
    
    if (is.null(stock_data)) {
      return(data.frame(Message = "No data available"))
    }
    
    df <- data.frame(
      Date = index(stock_data),
      Open = round(as.numeric(Op(stock_data)), 2),
      High = round(as.numeric(Hi(stock_data)), 2),
      Low = round(as.numeric(Lo(stock_data)), 2),
      Close = round(as.numeric(Cl(stock_data)), 2),
      Volume = as.numeric(Vo(stock_data))
    )
    
    DT::datatable(df, options = list(pageLength = 10, scrollX = TRUE))
  })
  
  # Comparison plot
  output$comparison_plot <- renderPlotly({
    withProgress(message = 'Loading comparison data...', {
      tryCatch({
        # Get data for both stocks
        data1 <- getSymbols(input$stock1, src = "yahoo", 
                           from = input$comparison_date_range[1], 
                           to = input$comparison_date_range[2], auto.assign = FALSE)
        data2 <- getSymbols(input$stock2, src = "yahoo", 
                           from = input$comparison_date_range[1], 
                           to = input$comparison_date_range[2], auto.assign = FALSE)
        
        # Create dataframe for plotting
        df <- data.frame(
          Date = index(data1),
          Stock1 = as.numeric(Cl(data1)),
          Stock2 = as.numeric(Cl(data2))
        )
        
        names(df)[2:3] <- c(names(nifty_50_stocks[nifty_50_stocks == input$stock1]),
                           names(nifty_50_stocks[nifty_50_stocks == input$stock2]))
        
        # Create plotly chart
        p <- plot_ly(df, x = ~Date) %>%
          add_lines(y = ~get(names(df)[2]), name = names(df)[2], line = list(color = "blue")) %>%
          add_lines(y = ~get(names(df)[3]), name = names(df)[3], line = list(color = "red")) %>%
          layout(title = "Stock Price Comparison",
                 xaxis = list(title = "Date"),
                 yaxis = list(title = "Price (₹)"))
        
        return(p)
      }, error = function(e) {
        plot_ly() %>% add_text(x = 0.5, y = 0.5, text = "Error loading comparison data")
      })
    })
  })
  
  # Market summary table
  output$summary_table <- DT::renderDataTable({
    withProgress(message = 'Loading market summary...', {
      tryCatch({
        summary_data <- list()
        
        for (i in 1:length(input$summary_stocks)) {
          symbol <- input$summary_stocks[i]
          company <- names(nifty_50_stocks[nifty_50_stocks == symbol])
          
          # Get recent data (last 5 days)
          data <- getSymbols(symbol, src = "yahoo", 
                           from = Sys.Date() - 5, 
                           to = Sys.Date(), auto.assign = FALSE)
          
          if (!is.null(data) && nrow(data) > 0) {
            current_price <- round(as.numeric(Cl(data)[nrow(data)]), 2)
            
            if (nrow(data) > 1) {
              prev_price <- as.numeric(Cl(data)[nrow(data)-1])
              change <- round(current_price - prev_price, 2)
              change_pct <- round((change / prev_price) * 100, 2)
            } else {
              change <- 0
              change_pct <- 0
            }
            
            volume <- as.numeric(Vo(data)[nrow(data)])
            
            summary_data[[i]] <- data.frame(
              Company = company,
              Symbol = symbol,
              Price = current_price,
              Change = change,
              Change_Pct = paste0(change_pct, "%"),
              Volume = format(volume, big.mark = ",", scientific = FALSE)
            )
          }
        }
        
        if (length(summary_data) > 0) {
          result_df <- do.call(rbind, summary_data)
          
          DT::datatable(result_df, 
                       options = list(pageLength = 15, scrollX = TRUE)) %>%
            DT::formatStyle("Change", 
                           backgroundColor = DT::styleInterval(0, c("lightcoral", "lightgreen"))) %>%
            DT::formatStyle("Change_Pct", 
                           backgroundColor = DT::styleInterval(0, c("lightcoral", "lightgreen")))
        } else {
          data.frame(Message = "No data available for selected stocks")
        }
      }, error = function(e) {
        data.frame(Message = "Error loading market summary")
      })
    })
  })
}

# Run the application
shinyApp(ui = ui, server = server)
