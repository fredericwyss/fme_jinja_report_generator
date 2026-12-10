# Custom tranformer to use Jinja2 for templating and generate a pdf via a weasyprint listening server
## Install on windows
1. Install FME Workbench
2. Double-click on `JinjaWeasyReportCreator.fmx` to install the custom transformer for FME 
3. In the windows command, execute : 
`.\install_libs.ps1` to install necessary python libraries in the python distribution of FME
4. You can now add the transformer to your FME Project
## How to use the transformer
The JinjaWeasyReportCreator transformer transforms each feature attribute and use it as a useable variable for the template. If the attribute contains a valid JSON, it parses it to create a python dict, useable in the template.
For example, if you have an attribute called `First_name`, you can use it in the template like this :
`<h1 class="title">{{First_name}}</h1>`

The transformer takes 5 inputs, each being feature attributes : 
-   The generated file name;
-   The destination directory;
-   The jinja template working directory;
-   The root template;
-   The address of a running weasyprint instance;

For each input feature, a pdf file is generated and being put in the destination directory;
