FROM rocker/shiny
# Install Packages
RUN R -e 'install.packages(c("shiny", "caugi", "remotes"))'
RUN R -e 'remotes::install_github("sachsmc/meraconstraints")'
# Copy App
COPY app /srv/shiny-server/
# run app
CMD ["/usr/bin/shiny-server"]
