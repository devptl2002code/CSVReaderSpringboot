<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Keyword Flow</title>

    <link rel="stylesheet" href="../assets/plugins/drawflow/drawflow.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
    <link href="../assets/css/select2-4.1.0.min.css" rel="stylesheet"/>
    <link href="../assets/css/filepond.min.css" rel="stylesheet">
    <link href="../assets/css/fpip.css" rel="stylesheet">


    <link rel="stylesheet" href="../assets/css/select2-bootstrap4.min.css">
    <link rel="stylesheet" href="../assets/css/bootstrap-icons.min.css"/>


    <script src="../assets/plugins/drawflow/drawflow.min.js"></script>
    <script src="../assets/plugins/drawflow/all.5.13.0.min.js"></script>
    <script src="../assets/plugins/drawflow/sweetalert2@9.js"></script>
    <script src="../assets/plugins/drawflow/micromodal.min.js"></script>
    <script src="../assets/js/libs/jquery-3.1.1.min.js"></script>
    <script src="../assets/plugins/select2/select2-4.1.0.min.js"></script>
    <script src="../js/filepond.min.js"></script>
    <script src="../assets/js/libs/fpfvt.js"></script>
    <script src="../assets/js/libs/fppfvsize.js"></script>
    <script src="../assets/js/libs/fppip.js"></script>
    <script src="../js/filepond.jquery.js"></script>


    <%-- Bootstrap 5.3.0 file--%>
    <link href="../../verticaltheme/src/bootstrap/css/bootstrap.min.css" rel="stylesheet">
    <script src="../../verticaltheme/src/bootstrap/js/bootstrap.bundle.min.js"></script>

    <!-- Bootstrap 5 -->
    <%--    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">--%>
    <%--    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>--%>
    <%--    <script src="../js/bootstrap.bundle.min.js"></script>--%>

    <%--    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@9"></script>--%>
    <%--    <script src="https://unpkg.com/micromodal/dist/micromodal.min.js"></script>--%>
    <%-- <script src="https://cdn.jsdelivr.net/gh/jerosoler/Drawflow/dist/drawflow.min.js"></script>--%>
    <%--    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.13.0/js/all.min.js"
                integrity="sha256-KzZiKy0DWYsnwMF+X1DvQngQ2/FxF7MF3Ff72XcpuPs=" crossorigin="anonymous"></script>--%>
    <%--<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/jerosoler/Drawflow@0.0.48/dist/drawflow.min.css">--%>

</head>
<body>

<header>
    <div class="row">
        <div class="col-xl-4 col-md-6 col-sm-12 mb-2">
            <h4 class="justify-content-center mt-2 font-weight-bold">
                <a href="../#wa/wabotmasterv4" target='_self' title="go to back page" style="text-decoration: none">
                    <img class="m-2 mb-3" src="../../img/left-arrows.png" width="30" alt="Home">
                    Chatbot Flow
                </a>

                <a class="btn-canvasinfo" onclick="showCanvasInfo()"
                   title="Information for how to use keywordflow canvas">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                         class="bi bi-info-lg" viewBox="0 0 16 16">
                        <path d="m9.708 6.075-3.024.379-.108.502.595.108c.387.093.464.232.38.619l-.975 4.577c-.255 1.183.14 1.74 1.067 1.74.72 0 1.554-.332 1.933-.789l.116-.549c-.263.232-.65.325-.905.325-.363 0-.494-.255-.402-.704zm.091-2.755a1.32 1.32 0 1 1-2.64 0 1.32 1.32 0 0 1 2.64 0"/>
                    </svg>
                    info
                </a>
            </h4>
        </div>
        <div class="col-xl-8 col-md-6 col-sm-12 mb-2">
            <a href="../#wa/addWaTemplate" target='_blank' class="btn-temp" style="text-decoration: none">Add
                Template </a>
            <a href="../#sms/groupmaster" target='_blank' class="btn-grp" style="text-decoration: none">Add Group </a>
            <a href="../#wa/wabotmasterv4" target='_self' class="btn-back" style="text-decoration: none"
               title='Chatbot manager report'>Back to Report</a>
        </div>
    </div>
</header>

<input type="hidden" id="wabotid" name="wabotid" value="<%=request.getParameter("wabotid")%>"/>

<div class="loader">
    <img src="../../img/Spinner1.gif" alt="Loading...">
</div>

<div class="wrapper" id="content">
    <div class="col">

        <%--Text Area--%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="textarea"
             style="background-color: #CBE4F9">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                 class="bi bi-justify-left" viewBox="0 0 16 16">
                <path fill-rule="evenodd"
                      d="M2 12.5a.5.5 0 0 1 .5-.5h7a.5.5 0 0 1 0 1h-7a.5.5 0 0 1-.5-.5m0-3a.5.5 0 0 1 .5-.5h11a.5.5 0 0 1 0 1h-11a.5.5 0 0 1-.5-.5m0-3a.5.5 0 0 1 .5-.5h11a.5.5 0 0 1 0 1h-11a.5.5 0 0 1-.5-.5m0-3a.5.5 0 0 1 .5-.5h11a.5.5 0 0 1 0 1h-11a.5.5 0 0 1-.5-.5"/>
            </svg> &nbsp;
            <span> Text Reply</span>
        </div>

        <%-- Text + Button --%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="textbtn"
             style="background-color: #ffeec9">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                 class="bi bi-menu-button-wide-fill" viewBox="0 0 16 16">
                <path d="M1.5 0A1.5 1.5 0 0 0 0 1.5v2A1.5 1.5 0 0 0 1.5 5h13A1.5 1.5 0 0 0 16 3.5v-2A1.5 1.5 0 0 0 14.5 0zm1 2h3a.5.5 0 0 1 0 1h-3a.5.5 0 0 1 0-1m9.927.427A.25.25 0 0 1 12.604 2h.792a.25.25 0 0 1 .177.427l-.396.396a.25.25 0 0 1-.354 0zM0 8a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2zm1 3v2a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1v-2zm14-1V8a1 1 0 0 0-1-1H2a1 1 0 0 0-1 1v2zM2 8.5a.5.5 0 0 1 .5-.5h9a.5.5 0 0 1 0 1h-9a.5.5 0 0 1-.5-.5m0 4a.5.5 0 0 1 .5-.5h6a.5.5 0 0 1 0 1h-6a.5.5 0 0 1-.5-.5"/>
            </svg> &nbsp;
            <span> Text + Button </span>
        </div>

        <%-- Media + Button --%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="medbtn"
             style="background-color: #c7d0ff">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                 class="bi bi-collection-play-fill" viewBox="0 0 16 16">
                <path d="M2.5 3.5a.5.5 0 0 1 0-1h11a.5.5 0 0 1 0 1zm2-2a.5.5 0 0 1 0-1h7a.5.5 0 0 1 0 1zM0 13a1.5 1.5 0 0 0 1.5 1.5h13A1.5 1.5 0 0 0 16 13V6a1.5 1.5 0 0 0-1.5-1.5h-13A1.5 1.5 0 0 0 0 6zm6.258-6.437a.5.5 0 0 1 .507.013l4 2.5a.5.5 0 0 1 0 .848l-4 2.5A.5.5 0 0 1 6 12V7a.5.5 0 0 1 .258-.437"/>
            </svg>
            &nbsp;
            <span> Media + Button </span>
        </div>

        <%-- Media + List --%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="medlist"
             style="background-color: #eeffb7">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-list-ul"
                 viewBox="0 0 16 16">
                <path fill-rule="evenodd"
                      d="M5 11.5a.5.5 0 0 1 .5-.5h9a.5.5 0 0 1 0 1h-9a.5.5 0 0 1-.5-.5m0-4a.5.5 0 0 1 .5-.5h9a.5.5 0 0 1 0 1h-9a.5.5 0 0 1-.5-.5m0-4a.5.5 0 0 1 .5-.5h9a.5.5 0 0 1 0 1h-9a.5.5 0 0 1-.5-.5m-3 1a1 1 0 1 0 0-2 1 1 0 0 0 0 2m0 4a1 1 0 1 0 0-2 1 1 0 0 0 0 2m0 4a1 1 0 1 0 0-2 1 1 0 0 0 0 2"/>
            </svg>
            &nbsp;
            <span> Media + List </span>
        </div>

        <%-- CTA URL Button --%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="ctabtn"
             style="background-color: #c4f1e2">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                 class="bi bi-box-arrow-up-right" viewBox="0 0 16 16">
                <path fill-rule="evenodd"
                      d="M8.636 3.5a.5.5 0 0 0-.5-.5H1.5A1.5 1.5 0 0 0 0 4.5v10A1.5 1.5 0 0 0 1.5 16h10a1.5 1.5 0 0 0 1.5-1.5V7.864a.5.5 0 0 0-1 0V14.5a.5.5 0 0 1-.5.5h-10a.5.5 0 0 1-.5-.5v-10a.5.5 0 0 1 .5-.5h6.636a.5.5 0 0 0 .5-.5"/>
                <path fill-rule="evenodd"
                      d="M16 .5a.5.5 0 0 0-.5-.5h-5a.5.5 0 0 0 0 1h3.793L6.146 9.146a.5.5 0 1 0 .708.708L15 1.707V5.5a.5.5 0 0 0 1 0z"/>
            </svg>&nbsp;
            <span> CTA URL Button </span>
        </div>

        <%-- Media Caption --%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="medcaption"
             style="background-color: #ffcaca">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-file-image"
                 viewBox="0 0 16 16">
                <path d="M8.002 5.5a1.5 1.5 0 1 1-3 0 1.5 1.5 0 0 1 3 0"/>
                <path d="M12 0H4a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h8a2 2 0 0 0 2-2V2a2 2 0 0 0-2-2M3 2a1 1 0 0 1 1-1h8a1 1 0 0 1 1 1v8l-2.083-2.083a.5.5 0 0 0-.76.063L8 11 5.835 9.7a.5.5 0 0 0-.611.076L3 12z"/>
            </svg> &nbsp;
            <span> Media Caption </span>
        </div>

        <%--WAPP Form--%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="wappform"
             style="background-color: #fffdb4">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-file-earmark-ruled" viewBox="0 0 16 16">
                <path d="M14 14V4.5L9.5 0H4a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h8a2 2 0 0 0 2-2M9.5 3A1.5 1.5 0 0 0 11 4.5h2V9H3V2a1 1 0 0 1 1-1h5.5zM3 12v-2h2v2zm0 1h2v2H4a1 1 0 0 1-1-1zm3 2v-2h7v1a1 1 0 0 1-1 1zm7-3H6v-2h7z"/>
            </svg> &nbsp;
            <span> WAPP Form</span>
        </div>

        <%--Template--%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="template"
             style="background-color: #D6CDEA">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                 class="bi bi-file-earmark-post" viewBox="0 0 16 16">
                <path d="M14 4.5V14a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V2a2 2 0 0 1 2-2h5.5zm-3 0A1.5 1.5 0 0 1 9.5 3V1H4a1 1 0 0 0-1 1v12a1 1 0 0 0 1 1h8a1 1 0 0 0 1-1V4.5z"/>
                <path d="M4 6.5a.5.5 0 0 1 .5-.5h7a.5.5 0 0 1 .5.5v7a.5.5 0 0 1-.5.5h-7a.5.5 0 0 1-.5-.5zm0-3a.5.5 0 0 1 .5-.5H7a.5.5 0 0 1 0 1H4.5a.5.5 0 0 1-.5-.5"/>
            </svg> &nbsp;
            <span> Template</span>
        </div>

        <%--Group--%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="group"
             style="background-color: #F9D8D6">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-people-fill"
                 viewBox="0 0 16 16">
                <path d="M7 14s-1 0-1-1 1-4 5-4 5 3 5 4-1 1-1 1zm4-6a3 3 0 1 0 0-6 3 3 0 0 0 0 6m-5.784 6A2.24 2.24 0 0 1 5 13c0-1.355.68-2.75 1.936-3.72A6.3 6.3 0 0 0 5 9c-4 0-5 3-5 4s1 1 1 1zM4.5 8a2.5 2.5 0 1 0 0-5 2.5 2.5 0 0 0 0 5"/>
            </svg> &nbsp;
            <span>Add to Group </span>
        </div>

        <%--Tags--%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="tag"
             style="background-color: #e6bfe8">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                 class="bi bi-bookmark-plus" viewBox="0 0 16 16">
                <path d="M2 2a2 2 0 0 1 2-2h8a2 2 0 0 1 2 2v13.5a.5.5 0 0 1-.777.416L8 13.101l-5.223 2.815A.5.5 0 0 1 2 15.5zm2-1a1 1 0 0 0-1 1v12.566l4.723-2.482a.5.5 0 0 1 .554 0L13 14.566V2a1 1 0 0 0-1-1z"/>
                <path d="M8 4a.5.5 0 0 1 .5.5V6H10a.5.5 0 0 1 0 1H8.5v1.5a.5.5 0 0 1-1 0V7H6a.5.5 0 0 1 0-1h1.5V4.5A.5.5 0 0 1 8 4"/>
            </svg> &nbsp;
            <span>Add to Tag</span>
        </div>

        <%--Forword URL--%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="forwordurl"
             style="background-color: #EFF9DA">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-link-45deg"
                 viewBox="0 0 16 16">
                <path d="M4.715 6.542 3.343 7.914a3 3 0 1 0 4.243 4.243l1.828-1.829A3 3 0 0 0 8.586 5.5L8 6.086a1 1 0 0 0-.154.199 2 2 0 0 1 .861 3.337L6.88 11.45a2 2 0 1 1-2.83-2.83l.793-.792a4 4 0 0 1-.128-1.287z"/>
                <path d="M6.586 4.672A3 3 0 0 0 7.414 9.5l.775-.776a2 2 0 0 1-.896-3.346L9.12 3.55a2 2 0 1 1 2.83 2.83l-.793.792c.112.42.155.855.128 1.287l1.372-1.372a3 3 0 1 0-4.243-4.243z"/>
            </svg> &nbsp;
            <span>Forword URL</span>
        </div>

        <%-- OPT-OUT Number--%>
        <div class="drag-drawflow" draggable="true" ondragstart="drag(event)" data-node="optout"
             style="background-color: rgba(255,133,133,0.62)">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-x-octagon"
                 viewBox="0 0 16 16">
                <path d="M4.54.146A.5.5 0 0 1 4.893 0h6.214a.5.5 0 0 1 .353.146l4.394 4.394a.5.5 0 0 1 .146.353v6.214a.5.5 0 0 1-.146.353l-4.394 4.394a.5.5 0 0 1-.353.146H4.893a.5.5 0 0 1-.353-.146L.146 11.46A.5.5 0 0 1 0 11.107V4.893a.5.5 0 0 1 .146-.353zM5.1 1 1 5.1v5.8L5.1 15h5.8l4.1-4.1V5.1L10.9 1z"/>
                <path d="M4.646 4.646a.5.5 0 0 1 .708 0L8 7.293l2.646-2.647a.5.5 0 0 1 .708.708L8.707 8l2.647 2.646a.5.5 0 0 1-.708.708L8 8.707l-2.646 2.647a.5.5 0 0 1-.708-.708L7.293 8 4.646 5.354a.5.5 0 0 1 0-.708"/>
            </svg> &nbsp;
            <span>Opt-out Number</span>
        </div>

    </div>
    <div class="col-right">
        <div id="drawflow" ondrop="drop(event)" ondragover="allowDrop(event)">

            <%--            <div class="btn-export" onclick="exportData()">Export</div>--%>
            <div class="btn-save" onclick="saveData()">Save Chatbot Flow</div>
            <div class="btn-clear" onclick="editor.clearModuleSelected()" title='Clear all content'>Clear</div>
            <div class="btn-lock" title="Not able to modify while locked.">
                <i id="lock" class="fas fa-lock-open" onclick="editor.editor_mode='fixed'; changeMode('lock');"></i>
                <i id="unlock" class="fas fa-lock" onclick="editor.editor_mode='edit'; changeMode('unlock');"
                   style="display:none;"></i>
            </div>
            <div class="bar-zoom">
                <i class="fas fa-search-minus" onclick="editor.zoom_out()"></i>
                <i class="fas fa-search" onclick="editor.zoom_reset()"></i>
                <i class="fas fa-search-plus" onclick="editor.zoom_in()"></i>
            </div>
        </div>
    </div>
</div>


<script>

    /* Total Numbers of text-box by add button */
    var maxTextboxes = 3;
    var mediaListNodes = 10;
    var mediaMap = new Map();
    var protocol = window.location.protocol;
    var servername = window.location.host;
    var id = document.getElementById("drawflow");
    const editor = new Drawflow(id);
    editor.reroute = true;
    $.fn.filepond.registerPlugin(FilePondPluginImagePreview, FilePondPluginFileValidateType, FilePondPluginFileValidateSize);

    document.addEventListener('keydown', (event) => editor.handleKeydown(event));

    /* Create Media Node */
    editor.on('nodeCreated', async function (id) {
        console.log("Node created " + id);
        var nodeinfo = editor.getNodeFromId(id);
        var iuniqueId = nodeinfo.data.iuniqueid;

        if (nodeinfo.name === "medcaption" || nodeinfo.name === "medbtn" || nodeinfo.name === "medlist") {
            $('#' + iuniqueId).filepond({
                allowMultiple: false,
                instantUpload: true,
                maxFileSize: '10MB',
                allowRevert: true,
                allowPaste: false,
                acceptedFileTypes: ['image/png', 'image/jpeg', 'video/mp4', 'video/3gpp', 'application/pdf'],
                maxFiles: 1,
                labelIdle: '<span class="filepond--label-action">Browse Media File</span>',
                server: {
                    url: '../wapp/upload/media',
                    process: {
                        onload: function (filename) {
                            mediaMap.set(iuniqueId, filename.toString());
                            setPosition(flowData);
                        }
                    },
                }
            });

            $('#' + iuniqueId).on('FilePond:removefile', function () {
                console.log("Media removed for node: " + iuniqueId);
                mediaMap.delete(iuniqueId);
                setPosition(flowData);
            });
        }


        var selectuniqueid = nodeinfo.data.selectuniqueid;
        $('#' + selectuniqueid).select2({
            theme: 'bootstrap4'
        });

        if (nodeinfo.name === "wappform") {
            const wappformData = await $.ajax({
                url: "../wapp/formname/getall",
                dataType: 'json'
            });
            var wappformOptions = '';
            wappformData.results.forEach(function (item) {
                wappformOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            $('#' + selectuniqueid).html(wappformOptions);

        }

        if (nodeinfo.name === "template") {
            const templateData = await $.ajax({
                url: "../wapp/report/template/getall",
                dataType: 'json'
            });
            const offtemplateData = await $.ajax({
                url: "../wapp/select/officaltemplate/getall",
                dataType: 'json'
            });
            var templateOptions = '';
            templateData.results.forEach(function (item) {
                templateOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            offtemplateData.results.forEach(function (item) {
                templateOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            $('#' + selectuniqueid).html(templateOptions);

        }
        if (nodeinfo.name === "group") {
            const groupData = await $.ajax({
                url: "../report/groupmaster/getall",
                dataType: 'json'
            });
            var groupOptions = '';
            groupData.results.forEach(function (item) {
                groupOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            $('#' + selectuniqueid).html(groupOptions);

        }
        if (nodeinfo.name === "tag") {
            const tagData = await $.ajax({
                url: "../getall/tags?isall=true",
                dataType: 'json'
            });
            var tagOptions = '';
            tagData.results.forEach(function (item) {
                tagOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            $('#' + selectuniqueid).html(tagOptions);
        }
    })


    /* Update when node is selected */
    editor.on('nodeSelected', function (id) {
        console.log("Node changed " + id);
        var nodeinfo = editor.getNodeFromId(id);
        var selectuniqueid = nodeinfo.data.selectuniqueid;

        if (nodeinfo.name === "wappform" || nodeinfo.name === "template" || nodeinfo.name === "group" || nodeinfo.name === "tag") {
            $('#' + selectuniqueid).on('change', function () {
                var updatedData = Object.assign({}, nodeinfo.data, {
                    actiontext: $(this).val()
                });
                editor.updateNodeDataFromId(id, updatedData);
            });
        }
    });


    var wabotid = $('#wabotid').val();
    $.ajax({
        url: "../wachat/get/flowtxt/" + wabotid,
        method: "GET",
        success: function (data) {
            console.log("get flowtxt data: " + JSON.stringify(data));
            editor.drawflow = data;

            editor.start();

            setTimeout(function () {
                selectValues(data);
            }, 100);

            setTimeout(function () {
                setPosition(data);
            }, 1000);

        },
        error: function () {
            editor.drawflow = {
                "drawflow": {
                    "Home": {
                        "data": {
                            "1": {
                                "id": 1,
                                "name": "textarea",
                                "data": {"keyword": "", "keyaction": "TEXT", "actiontext": "", "headerid": "header-0"},
                                "class": "textarea",
                                "html": `
                                           <div class="card text-center" style="background-color: #a7ffa1; border-color: rgba(89,173,81,0.52); border-width: 2px">
                                              <div class="card-header">
                                               <h6> Starting Keyword </h6>
                                              </div>
                                              <div class="card-body" style="background-color: #beffb9">
                                                <input type="text" id="startkeyword" class="form-control" df-keyword placeholder="Keyword">
                                              </div>
                                             <div class="card-footer">

                                              </div>
                                            </div>
                                            `,
                                "typenode": false,
                                "inputs": {},
                                "outputs": {"output_1": {"connections": []}},
                                "pos_x": 30,
                                "pos_y": 300
                            }
                        }
                    }
                }
            };

            editor.start();
        }
    });


    // find node id and set action text of that node
    function selectValues(data) {
        Object.values(data.drawflow.Home.data).forEach(node => {
            processNode(node);
            processMediaCapNode(node, data.mediamap);
            processSelectNode(node);
        });
    }

    var flowData = "";

    function setPosition(data) {
        flowData = data;
        let totalNodes = Object.keys(data.drawflow.Home.data).length;

        for (let i = 1; i <= totalNodes; i++) {
            let nodeId = i.toString();
            let nd = data.drawflow.Home.data[nodeId];


            if (nd) {
                let currentPosY = nd.pos_y; // Get current Y position
                let currentPosX = nd.pos_x; // Get current X position


                var newposY = currentPosY + 1; // Increment the Y position by 1
                var newposX = currentPosX + 1; // Increment the X position by 1

                // Update the node's position
                editor.drawflow.drawflow.Home.data[nodeId].pos_x = newposX;
                editor.drawflow.drawflow.Home.data[nodeId].pos_y = newposY;


                let nodeElement = document.getElementById("node-" + nodeId);
                if (nodeElement) {
                    nodeElement.style.top = newposY + "px";
                    nodeElement.style.left = newposX + "px";
                }

                // Update the connections
                editor.updateConnectionNodes("node-" + nodeId);
            }
        }
    }

    editor.on('connectionCreated', function (connection) {
        var parentNodeId = connection.output_id;
        var childNodeId = connection.input_id;

        var parentNode = editor.getNodeFromId(parentNodeId);
        var childNode = editor.getNodeFromId(childNodeId);
        var parentValue = "";

        // find input node index from parent node
        var parentOutputIndex = connection.output_class.replace('output_', '');
        // get qreply i/p box id by index
        var parentInputId = parentNode.data.uniqueid + "qreply" + parentOutputIndex;
        var headerId = childNode.data.headerid;


        if (parentNode.data.headerid === "header-0") {
            // for stating keyword
            parentValue = parentNode.data.keyword;
            updateChildNodeHeader("startkeyword", parentValue, headerId);

        } else if (parentNode.name === "textbtn" || parentNode.name === "medbtn" || parentNode.name === "medlist") {

            // input node which connected with parent output node
            var childInputId = childNode.inputs.input_1.connections[0].input.replace('output_', '');
            parentValue = parentNode.data.qreplyArr[Number(childInputId) - 1];
            updateChildNodeHeader(parentInputId, parentValue, headerId);

        }
    });


    // update the card-header of the child node
    function updateChildNodeHeader(parentInputId, parentValue, headerId) {
        $("#" + headerId).html(
            $("<h6>").attr("class", parentInputId).text(parentValue)
        );
    }


    // set position for single node
    /*
        function setPosAterMediaUpdate(node) {

            let currentPosY = node.pos_y; // Get current Y position
            let currentPosX = node.pos_x; // Get current X position

            // Correctly update the positions
            var newposY = currentPosY + 1; // Increment the Y position by 1
            var newposX = currentPosX + 1; // Increment the X position by 1

            // Update the node's position
            node.pos_x = newposX;
            node.pos_y = newposY;

            document.getElementById("node-2").style.top = newposY + "px";
            document.getElementById("node-2").style.left = newposX + "px";

            editor.updateConnectionNodes("node-2");
        }
    */


    // For only One-Input and One-Output
    editor.on("connectionCreated", function (info) {
        const nodeInfo = editor.getNodeFromId(info.input_id);
        if (nodeInfo.inputs[info.input_class].connections.length > 1) {
            const removeConnectionInfo = nodeInfo.inputs[info.input_class].connections[0];
            editor.removeSingleConnection(removeConnectionInfo.node, info.input_id, removeConnectionInfo.input, info.input_class);
        }
    });

    editor.on("connectionCreated", function (info) {
        const nodeInfo = editor.getNodeFromId(info.output_id);
        if (nodeInfo.outputs[info.output_class].connections.length > 1) {
            const removeConnectionInfo = nodeInfo.outputs[info.output_class].connections[0];
            editor.removeSingleConnection(info.output_id, removeConnectionInfo.node, info.output_class, removeConnectionInfo.output);
        }
    });


    /* DRAG EVENT */

    /* Mouse and Touch Actions */
    var elements = document.getElementsByClassName('drag-drawflow');
    for (var i = 0; i < elements.length; i++) {
        elements[i].addEventListener('touchend', drop, false);
        elements[i].addEventListener('touchmove', positionMobile, false);
        elements[i].addEventListener('touchstart', drag, false);
    }

    var mobile_item_selec = '';
    var mobile_last_move = null;

    function positionMobile(ev) {
        mobile_last_move = event;
    }

    function allowDrop(ev) {
        ev.preventDefault();
    }

    function drag(ev) {
        if (ev.type === "touchstart") {
            mobile_item_selec = ev.target.closest(".drag-drawflow").getAttribute('data-node');
        } else {
            ev.dataTransfer.setData("node", ev.target.getAttribute('data-node'));
        }
    }

    function drop(ev) {
        if (ev.type === "touchend") {
            var parentdrawflow = document.elementFromPoint(mobile_last_move.touches[0].clientX, mobile_last_move.touches[0].clientY).closest("#drawflow");
            if (parentdrawflow != null) {
                addNodeToDrawFlow(mobile_item_selec, mobile_last_move.touches[0].clientX, mobile_last_move.touches[0].clientY);
            }
            mobile_item_selec = '';
        } else {
            ev.preventDefault();
            var data = ev.dataTransfer.getData("node");
            addNodeToDrawFlow(data, ev.clientX, ev.clientY);
        }

    }

    function addNodeToDrawFlow(name, pos_x, pos_y) {
        if (editor.editor_mode === 'fixed') {
            return false;
        }
        pos_x = pos_x * (editor.precanvas.clientWidth / (editor.precanvas.clientWidth * editor.zoom)) - (editor.precanvas.getBoundingClientRect().x * (editor.precanvas.clientWidth / (editor.precanvas.clientWidth * editor.zoom)));
        pos_y = pos_y * (editor.precanvas.clientHeight / (editor.precanvas.clientHeight * editor.zoom)) - (editor.precanvas.getBoundingClientRect().y * (editor.precanvas.clientHeight / (editor.precanvas.clientHeight * editor.zoom)));


        switch (name) {

            case 'textarea':
                var headerid = 'headerid-' + (new Date().getTime());
                var textarea = '' +
                    '<div class="card text-center" style="background-color: #b0daff; border-color: rgba(97,144,185,0.58); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[Text Reply]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #CBE4F9">' +
                    '<textarea class="form-control" maxlength="1024" rows="5" df-actiontext placeholder="Enter text"></textarea>' +
                    '</div>' +
                    '<div class="card-footer">' +
                    '</div>' +
                    '</div>';

                editor.addNode('textarea', 1, 0, pos_x, pos_y, 'textarea', {
                    "keyword": '',
                    "keyaction": "TEXT",
                    "actiontext": '',
                    "headerid": headerid,
                }, textarea);
                break;


            case 'textbtn':
                var headerid = 'headerid-' + (new Date().getTime());
                var uniqueId = 'node-' + (new Date().getTime());
                var counter = 0;
                var qreplyArr = [];
                var textbtn = '<div class="card text-center" style="background-color: #fcd791; border-color: rgba(197,169,115,0.64); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[Text + Button]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #ffeec9">' +
                    '<textarea df-actiontext class="form-control" maxlength="1024" rows="5" placeholder="Enter text"></textarea>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '<div class="div_quickreply" id="' + uniqueId + '">' +
                    '<div class="div_addnewbtn"></div>' +
                    '<div class="btn-container">' +
                    '<button class="btn add-button" style="background-color: lightseagreen;" type="button"> Add button </button>' +
                    '</div>' +
                    '</div>' +
                    '</div>' +
                    '</div>';

                var nodeId = editor.addNode('textbtn', 1, 0, pos_x, pos_y, 'textbtn', {
                    "keyword": '',
                    "keyaction": "TEXTBTN",
                    "actiontext": '',
                    "qreplyArr": qreplyArr,
                    "uniqueid": uniqueId,
                    "headerid": headerid,
                }, textbtn);

            function createButtontextbtn(index, id, uniqueId) {

                var deleteId = nodeId + "_" + index;
                var preDeleteId = index - 1;
                $("#" + nodeId + "_" + preDeleteId).css("visibility", "hidden");

                return $("<div class='btn-container'>")
                    .addClass("input-group mb-2")
                    .append(
                        $("<input>")
                            .attr("type", "text")
                            .addClass("form-control")
                            .attr("placeholder", "Button Text")
                            .attr("maxlength", 20)
                            .attr("id", id)
                            .on("input", function () {
                                updateQreplyArrtextbtn(index, $(this).val());
                            })
                    )
                    .append(
                        $("<button>")
                            .addClass("btn delete-btn")
                            .css({"background-color": "red"})
                            .text("Delete")
                            .attr("id", deleteId)
                            .click(function () {
                                var textValue = $(this).siblings("input").val();
                                $(this).closest(".btn-container").remove();
                                removeFromQreplyArrtextbtn(textValue);
                                counter--;
                                $("#" + uniqueId + " .add-button").show();

                                // Remove output node
                                var findex = index + 1;
                                console.log("delete node:  nodeId:" + nodeId + " index:" + findex)
                                editor.removeNodeOutput(nodeId, "output_" + findex);

                                $("#" + nodeId + "_" + preDeleteId).css("visibility", "");
                            })
                    );
            }

            function updateQreplyArrtextbtn(index, value) {
                qreplyArr[index] = value;
            }

            function removeFromQreplyArrtextbtn(value) {
                var index = qreplyArr.indexOf(value);
                if (index !== -1) {
                    qreplyArr.splice(index, 1);
                }
            }

                $("#" + uniqueId).on("click", ".add-button", function () {
                    if (counter < maxTextboxes) {
                        counter++;

                        var index = counter - 1;
                        var id = uniqueId + "qreply" + counter;

                        var newTextbox = createButtontextbtn(index, id, uniqueId);
                        $("#" + uniqueId + " .div_addnewbtn").append(newTextbox);

                        if (counter === maxTextboxes) {
                            $("#" + uniqueId + " .add-button").hide();
                        }

                        // Add output node
                        var findex = index + 1;
                        console.log("add node:  nodeId:" + nodeId + " index:" + findex)
                        editor.addNodeOutput(nodeId, findex);
                    }
                });

                break;


            case 'medbtn':
                var headerid = 'headerid-' + (new Date().getTime());
                var uniqueId = 'node-' + (new Date().getTime());
                var iuniqueId = 'inode-' + (new Date().getTime());
                var counter = 0;
                var qreplyArr = [];
                var medbtn = '<div class="card text-center" style="background-color: #c7d0ff; border-color: rgba(137,146,203,0.56); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[Media + Button]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #d7dcfa">' +
                    '<input type="file" name="file" id="' + iuniqueId + '">' +
                    '<textarea df-actiontext class="form-control" rows="5" maxlength="1024" placeholder="Enter Media Caption"></textarea>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '<div class="div_quickreply" id="' + uniqueId + '">' +
                    '<div class="div_addnewbtn"></div>' +
                    '<div class="btn-container">' +
                    '<button class="btn add-button" style="background-color: lightseagreen" type="button"> Add button </button></div>' +
                    '</div>' +
                    '</div>' +
                    '</div>' +
                    '</div>';


                var nodeId = editor.addNode('medbtn', 1, 0, pos_x, pos_y, 'medbtn', {
                    "keyword": '',
                    "keyaction": "MEDBTN",
                    "actiontext": '',
                    "qreplyArr": qreplyArr,
                    "uniqueid": uniqueId,
                    "iuniqueid": iuniqueId,
                    "headerid": headerid,
                }, medbtn);

            function createButtonmedbtn(index, id, uniqueId) {

                var deleteId = nodeId + "_" + index;
                var preDeleteId = index - 1;
                $("#" + nodeId + "_" + preDeleteId).css("visibility", "hidden");

                return $("<div class='btn-container'>")
                    .addClass("input-group mb-1")
                    .append(
                        $("<input>")
                            .attr("type", "text")
                            .addClass("form-control")
                            .attr("placeholder", "Button Text")
                            .attr("maxlength", 20)
                            .attr("id", id)
                            .on("input", function () {
                                updateQreplyArrmedbtn(index, $(this).val());
                            })
                    )
                    .append(
                        $("<button>")
                            .addClass("btn delete-btn")
                            .css({"background-color": "red"})
                            .text("Delete")
                            .attr("id", deleteId)
                            .click(function () {
                                var textValue = $(this).siblings("input").val();
                                $(this).closest(".btn-container").remove();
                                removeFromQreplyArrmedbtn(textValue);
                                counter--;
                                $("#" + uniqueId + " .add-button").show();

                                // Remove output node
                                var findex = index + 1;
                                console.log("delete node:  nodeId:" + nodeId + " index:" + findex)
                                editor.removeNodeOutput(nodeId, "output_" + findex);

                                $("#" + nodeId + "_" + preDeleteId).css("visibility", "");
                            })
                    );
            }

            function updateQreplyArrmedbtn(index, value) {
                qreplyArr[index] = value;
            }

            function removeFromQreplyArrmedbtn(value) {
                var index = qreplyArr.indexOf(value);
                if (index !== -1) {
                    qreplyArr.splice(index, 1);
                }
            }

                $("#" + uniqueId).on("click", ".add-button", function () {
                    if (counter < maxTextboxes) {
                        counter++;

                        var index = counter - 1;
                        var id = uniqueId + "qreply" + counter;

                        var newTextbox = createButtonmedbtn(index, id, uniqueId);
                        $("#" + uniqueId + " .div_addnewbtn").append(newTextbox);

                        if (counter === maxTextboxes) {
                            $("#" + uniqueId + " .add-button").hide();
                        }

                        // Add output node
                        var findex = index + 1;
                        console.log("add node:  nodeId:" + nodeId + " index:" + findex)
                        editor.addNodeOutput(nodeId, findex);
                    }
                });

                break;

            case 'medlist':
                var headerid = 'headerid-' + (new Date().getTime());
                var uniqueId = 'node-' + (new Date().getTime());
                var iuniqueId = 'inode-' + (new Date().getTime());
                var counter = 0;
                var qreplyArr = [];
                var medlist = '<div class="card text-center" style="background-color: #ddeeaa; border-color: rgba(147,161,102,0.66); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[Media + List]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #f4ffd6">' +
                    // '<input type="file" name="file" id="' + iuniqueId + '">' +
                    '<textarea df-actiontext class="form-control" rows="5" maxlength="1024" placeholder="Enter Media Caption"></textarea>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '<div class="div_quickreply" id="' + uniqueId + '">' +
                    '<div class="div_addnewbtn"></div>' +
                    '<div class="btn-container">' +
                    '<button class="btn add-button" style="background-color: lightseagreen" type="button"> Add </button></div>' +
                    '</div>' +
                    '</div>' +
                    '</div>' +
                    '</div>';


                var nodeId = editor.addNode('medlist', 1, 0, pos_x, pos_y, 'medlist', {
                    "keyword": '',
                    "keyaction": "MEDBTN",
                    "actiontext": '',
                    "qreplyArr": qreplyArr,
                    "uniqueid": uniqueId,
                    "iuniqueid": iuniqueId,
                    "headerid": headerid,
                }, medlist);

            function createButtonmedlist(index, id, uniqueId) {

                var deleteId = nodeId + "_" + index;
                var preDeleteId = index - 1;
                $("#" + nodeId + "_" + preDeleteId).css("visibility", "hidden");

                return $("<div class='btn-container'>")
                    .addClass("input-group mb-1")
                    .append(
                        $("<input>")
                            .attr("type", "text")
                            .addClass("form-control")
                            .attr("placeholder", "Button Text")
                            .attr("maxlength", 24)
                            .attr("id", id)
                            .on("input", function () {
                                updateQreplyArrmedlist(index, $(this).val());
                            })
                    )
                    .append(
                        $("<button>")
                            .addClass("btn delete-btn")
                            .css({"background-color": "red"})
                            .text("Delete")
                            .attr("id", deleteId)
                            .click(function () {
                                var textValue = $(this).siblings("input").val();
                                $(this).closest(".btn-container").remove();
                                removeFromQreplyArrmedlist(textValue);
                                counter--;
                                $("#" + uniqueId + " .add-button").show();

                                // Remove output node
                                var findex = index + 1;
                                console.log("delete node:  nodeId:" + nodeId + " index:" + findex)
                                editor.removeNodeOutput(nodeId, "output_" + findex);

                                $("#" + nodeId + "_" + preDeleteId).css("visibility", "");
                            })
                    );
            }

            function updateQreplyArrmedlist(index, value) {
                qreplyArr[index] = value;
            }

            function removeFromQreplyArrmedlist(value) {
                var index = qreplyArr.indexOf(value);
                if (index !== -1) {
                    qreplyArr.splice(index, 1);
                }
            }

                $("#" + uniqueId).on("click", ".add-button", function () {
                    if (counter < mediaListNodes) {
                        counter++;

                        var index = counter - 1;
                        var id = uniqueId + "qreply" + counter;

                        var newTextbox = createButtonmedlist(index, id, uniqueId);
                        $("#" + uniqueId + " .div_addnewbtn").append(newTextbox);

                        if (counter === mediaListNodes) {
                            $("#" + uniqueId + " .add-button").hide();
                        }

                        // Add output node
                        var findex = index + 1;
                        console.log("add node:  nodeId:" + nodeId + " index:" + findex)
                        editor.addNodeOutput(nodeId, findex);
                    }
                });

                break;

            case 'ctabtn':
                var headerid = 'headerid-' + (new Date().getTime());
                var ctabtn = '<div class="card text-center" style="background-color: #b4ded0; border-color: rgba(111,171,148,0.66); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[CTA URL Button]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #daf3e9">' +
                    '<textarea df-actiontext class="form-control" rows="5" maxlength="1024" placeholder="Enter text"></textarea>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '<input class="form-control mb-1" style="background-color: lightseagreen; color: white; font-size: large; text-align: center" type="text" title="enter cta button caption" df-ctacap placeholder="Button Caption">' +
                    '<input class="form-control" type="text" title="enter cta button url" df-ctaurl placeholder="Enter URL">' +
                    '</div>' +
                    '</div>';

                editor.addNode('ctabtn', 1, 0, pos_x, pos_y, 'ctabtn', {
                    "keyword": '',
                    "keyaction": "CTABTN",
                    "actiontext": '',
                    "ctacap": 'Visit Now',
                    "ctaurl": 'http://',
                    "headerid": headerid,
                }, ctabtn);
                break;


            case 'medcaption':
                var headerid = 'headerid-' + (new Date().getTime());
                var iuniqueId = 'inode-' + (new Date().getTime());
                var medcaption = '<div class="card text-center" style="background-color: #ffcaca; border-color: rgba(180,138,138,0.72); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[Media Caption]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #ffe0e0">' +
                    '<input type="file" name="file" id="' + iuniqueId + '">' +
                    '<textarea df-actiontext class="form-control" rows="5" maxlength="1024" placeholder="Enter Image Caption"></textarea>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '</div>' +
                    '</div>';

                editor.addNode('medcaption', 1, 0, pos_x, pos_y, 'medcaption', {
                    "keyword": '',
                    "keyaction": "MEDCAP",
                    "actiontext": '',
                    "iuniqueid": iuniqueId,
                    "headerid": headerid,
                }, medcaption);

                break;

            case 'wappform':
                var selectuniqueid = 'selectnode-' + (new Date().getTime());
                var headerid = 'headerid-' + (new Date().getTime());
                var wappform = '<div class="card text-center" style="background-color: #fffdb4; border-color: #e0dc57; border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[WAPP Form]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #fffdca">' +
                    '<select id="' + selectuniqueid + '" class="form-control mt-3 wappform" style="width: 100%">' +
                    '</select>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '</div>' +
                    '</div>';

                editor.addNode('wappform', 1, 0, pos_x, pos_y, 'wappform', {
                    "keyword": '',
                    "keyaction": "WFORM",
                    "actiontext": '',
                    "selectuniqueid": selectuniqueid,
                    "headerid": headerid,
                }, wappform);

                break;

            case 'template':
                var selectuniqueid = 'selectnode-' + (new Date().getTime());
                var headerid = 'headerid-' + (new Date().getTime());
                var template = '<div class="card text-center" style="background-color: #c8b5f1; border-color: rgba(137,119,176,0.75); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[Template]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #D6CDEA">' +
                    '<select id="' + selectuniqueid + '" class="form-control mt-3 watemplate" style="width: 100%">' +
                    '</select>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '</div>' +
                    '</div>';

                editor.addNode('template', 1, 0, pos_x, pos_y, 'template', {
                    "keyword": '',
                    "keyaction": "TEMPLATE",
                    "actiontext": '',
                    "selectuniqueid": selectuniqueid,
                    "headerid": headerid,
                }, template);

                break;


            case 'group':
                var headerid = 'headerid-' + (new Date().getTime());
                var selectuniqueid = 'selectnode-' + (new Date().getTime());
                var group = '<div class="card text-center" style="background-color: #F9D8D6; border-color: rgba(150,112,109,0.72); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[Add to Group]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #ffeeee">' +
                    '<select id="' + selectuniqueid + '" class="form-control mt-3 wagroup" style="width: 100%">' +
                    '</select>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '</div>' +
                    '</div>';

                editor.addNode('group', 1, 0, pos_x, pos_y, 'group', {
                    "keyword": '',
                    "keyaction": "GROUP",
                    "actiontext": '',
                    "selectuniqueid": selectuniqueid,
                    "headerid": headerid,
                }, group);


                break;

            case 'tag':
                var headerid = 'headerid-' + (new Date().getTime());
                var selectuniqueid = 'selectnode-' + (new Date().getTime());
                var tag = '<div class="card text-center" style="background-color: #e6b0ea; border-color: rgba(140,98,143,0.67); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[Add to Tag]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #e6bfe8">' +
                    '<select id="' + selectuniqueid + '" class="form-control mt-3 watag" style="width: 100%">' +
                    '</select>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '</div>' +
                    '</div>';

                editor.addNode('tag', 1, 0, pos_x, pos_y, 'tag', {
                    "keyword": '',
                    "keyaction": "TAG",
                    "actiontext": '',
                    "selectuniqueid": selectuniqueid,
                    "headerid": headerid,
                }, tag);

                break;


            case 'forwordurl':
                var headerid = 'headerid-' + (new Date().getTime());
                var forwordurl = '<div class="card text-center" style="background-color: #d3eaa6; border-color: rgba(140,159,103,0.7); border-width: 2px">' +
                    '<div class="card-header">' +
                    '<span id="' + headerid + '"></span><small style="font-size: 12px">[Forward URL]</small>' +
                    '</div>' +
                    '<div class="card-body" style="background-color: #EFF9DA">' +
                    '<textarea df-actiontext class="form-control" rows="5" maxlength="1024" placeholder="Enter HTTP URL"></textarea>' +
                    '</div>' +
                    '<div class="card-footer text-muted">' +
                    '<button class="btn-urlinfo" onclick="showForwordUrlInfo()" title="Info of create JSON Webhook">Info</button>' +
                    '</div>' +
                    '</div>';

                editor.addNode('forwordurl', 1, 0, pos_x, pos_y, 'forwordurl', {
                    "keyword": '',
                    "keyaction": "FORWORDURL",
                    "actiontext": '',
                    "headerid": headerid,
                }, forwordurl);
                break;

            case 'optout':
                var optout = '<div class="card text-center" style="background-color: rgb(255,183,183); border-color: rgba(255,71,71,0.76); border-width: 2px">' +
                    '<div class="card-header">' +
                    'Opt-Out Number' +
                    '</div>' +
                    '</div>';

                editor.addNode('optout', 1, 0, pos_x, pos_y, 'optout', {
                    "keyword": '',
                    "keyaction": "OPTOUT",
                    "actiontext": ''
                }, optout);
                break;

            default:
        }
    }

    $(document).on('input', 'input', function () {
        var inputId = $(this).attr('id');
        $('.' + inputId).text($(this).val());
    });


    /* Processing Nodes Data */


    /* Select Node : WAPP Form, Template, Group, Tags */
    async function processSelectNode(node) {
        if (!node || !node.data) {
            console.error("Node data is undefined or not properly structured:", node);
            return;
        }

        var selectuniqueid = node.data.selectuniqueid;
        $('#' + selectuniqueid).select2({
            theme: 'bootstrap4'
        });

        if (node.name === "wappform") {
            const wappformData = await $.ajax({
                url: "../wapp/formname/getall",
                dataType: 'json'
            });
            var wappformOptions = '';
            wappformData.results.forEach(function (item) {
                wappformOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            $('#' + selectuniqueid).html(wappformOptions);
        }
        if (node.name === "template") {
            const templateData = await $.ajax({
                url: "../wapp/report/template/getall",
                dataType: 'json'
            });
            const offtemplateData = await $.ajax({
                url: "../wapp/select/officaltemplate/getall",
                dataType: 'json'
            });
            var templateOptions = '';
            templateData.results.forEach(function (item) {
                templateOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            offtemplateData.results.forEach(function (item) {
                templateOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            $('#' + selectuniqueid).html(templateOptions);
        }
        if (node.name === "group") {
            const groupData = await $.ajax({
                url: "../report/groupmaster/getall",
                dataType: 'json'
            });
            var groupOptions = '';
            groupData.results.forEach(function (item) {
                groupOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            $('#' + selectuniqueid).html(groupOptions);
        }
        if (node.name === "tag") {
            const tagData = await $.ajax({
                url: "../getall/tags?isall=true",
                dataType: 'json'
            });
            var tagOptions = '';
            tagData.results.forEach(function (item) {
                tagOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            $('#' + selectuniqueid).html(tagOptions);
        }

        var actionText = node.data.actiontext;
        setTimeout(function () {
            $('#' + selectuniqueid).val(actionText).trigger('change');
        }, 500);
    }


    /* Media Node */
    function processMediaCapNode(node, mediamap) {
        if (!node || !node.data) {
            console.error("Node data is undefined or not properly structured:", node);
            return;
        }

        var iuniqueId = node.data.iuniqueid;

        var jsonMap = new Map();
        mediamap === eval(mediamap);
        for (const key in mediamap) {
            jsonMap.set(key, mediamap[key]);
        }

        var mediapath = protocol + '//' + servername + '/' + jsonMap.get(iuniqueId);


        if (node.name === "medcaption" || node.name === "medbtn" || node.name === "medlist") {

            var filePondElement = $("#" + iuniqueId);
            if (!filePondElement.hasClass('filepond--root')) {
                filePondElement.filepond({
                    allowMultiple: false,
                    instantUpload: true,
                    maxFileSize: '10MB',
                    allowRevert: true,
                    allowPaste: false,
                    acceptedFileTypes: ['image/png', 'image/jpeg', 'video/mp4', 'video/3gpp', 'application/pdf'],
                    maxFiles: 1,
                    labelIdle: '<span class="filepond--label-action">Browse Media File</span>',
                    server: {
                        url: '../wapp/upload/media',
                        process: {
                            onload: function (filename) {
                                if (filename && filename !== "undefined") {
                                    $('#' + iuniqueId).val(filename.toString());
                                    mediaMap.set(iuniqueId, filename.toString());
                                    setPosition(flowData);
                                } else {
                                    console.warn("Filename is undefined or empty.");
                                }
                            }
                        },
                    }
                });
                $('#' + iuniqueId).on('FilePond:removefile', function () {
                    console.log("Media removed for node: " + iuniqueId);
                    mediaMap.delete(iuniqueId);
                    setPosition(flowData);
                });
            }

            // Add the file to FilePond
            if (mediapath && mediapath.trim() !== "" && !mediapath.endsWith("undefined")) {
                filePondElement.filepond('addFile', mediapath).then(function (fileItem) {
                    console.log("File added:", fileItem);
                }).catch(function (error) {
                    console.error("Failed to add file:", error);
                });
            }


            // Handle file processing event
            filePondElement.on('FilePond:processfile', function (e) {
                console.log('File processed', e);
            });
        }
    }

    FilePond.create(document.querySelectorAll('.filepond'));


    /* For Multiple btn Node */
    function processNode(node) {

        var qreplyArr = node.data.qreplyArr || [];
        var uniqueId = node.data.uniqueid;
        var counter = qreplyArr.length;
        var nodeId = node.id;

        function createButton(index, id, uniqueId, value) {

            var deleteId = nodeId + "_" + index;
            var preDeleteId = index - 1;
            $("#" + nodeId + "_" + preDeleteId).css("visibility", "hidden");

            return $("<div class='btn-container'>")
                .addClass("input-group mb-2")
                .append(
                    $("<input>")
                        .attr("type", "text")
                        .addClass("form-control")
                        .attr("placeholder", "Button Text")
                        .attr("maxlength", 20)
                        .attr("id", id)
                        .val(value)
                        .on("input", function () {
                            updateQreplyArr(index, $(this).val());
                        })
                )
                .append(
                    $("<button>")
                        .addClass("btn delete-btn")
                        .css({"background-color": "red"})
                        .text("Delete")
                        .attr("id", deleteId)
                        .click(function () {
                            var textValue = $(this).siblings("input").val();
                            $(this).closest(".btn-container").remove();
                            removeFromQreplyArr(textValue);
                            counter--;
                            $("#" + uniqueId + " .add-button").show();

                            // Remove output node
                            var findex = index + 1;
                            console.log("delete node:  nodeId:" + nodeId + " index:" + findex)
                            editor.removeNodeOutput(nodeId, "output_" + findex);

                            $("#" + nodeId + "_" + preDeleteId).css("visibility", "");
                        })
                );
        }

        function updateQreplyArr(index, value) {
            qreplyArr[index] = value;
        }

        function removeFromQreplyArr(value) {
            var index = qreplyArr.indexOf(value);
            if (index !== -1) {
                qreplyArr.splice(index, 1);
            }
        }

        if (node.name === "textbtn" || node.name === "medbtn") {

            $("#" + uniqueId).on("click", ".add-button", function () {
                if (counter < maxTextboxes) {
                    counter++;

                    var index = counter - 1;
                    var id = uniqueId + "qreply" + counter;

                    var newTextbox = createButton(index, id, uniqueId, "");
                    $("#" + uniqueId + " .div_addnewbtn").append(newTextbox);

                    if (counter === maxTextboxes) {
                        $(this).hide();
                    }

                    // Add output node
                    var findex = index + 1;
                    console.log("add node:  nodeId:" + nodeId + " index:" + findex)
                    editor.addNodeOutput(nodeId, findex);
                }
            });

            qreplyArr.forEach(function (value, index) {
                var id = uniqueId + "qreply" + (index + 1);
                var buttonDiv = createButton(index, id, uniqueId, value);
                $("#" + uniqueId + " .div_addnewbtn").append(buttonDiv);
            });

            if (counter >= maxTextboxes) {
                $("#" + uniqueId + " .add-button").hide();
            }
        } else if (node.name === "medlist") {

            $("#" + uniqueId).on("click", ".add-button", function () {
                if (counter < mediaListNodes) {
                    counter++;

                    var index = counter - 1;
                    var id = uniqueId + "qreply" + counter;

                    var newTextbox = createButton(index, id, uniqueId, "");
                    $("#" + uniqueId + " .div_addnewbtn").append(newTextbox);

                    if (counter === mediaListNodes) {
                        $(this).hide();
                    }

                    // Add output node
                    var findex = index + 1;
                    console.log("add node:  nodeId:" + nodeId + " index:" + findex)
                    editor.addNodeOutput(nodeId, findex);
                }
            });

            qreplyArr.forEach(function (value, index) {
                var id = uniqueId + "qreply" + (index + 1);
                var buttonDiv = createButton(index, id, uniqueId, value);
                $("#" + uniqueId + " .div_addnewbtn").append(buttonDiv);
            });

            if (counter >= mediaListNodes) {
                $("#" + uniqueId + " .add-button").hide();
            }
        }
    }


    function showForwordUrlInfo() {

        Swal.fire({
            html: `<div style="text-align: left; justify-content: left;">
        <b>We will PUSH JSON Body to your Webhook</b> <br><br>

        <small>
            <span style="color: red; font-style: italic"> * Kindly make JSON Webhook. our JSON body will be like, </span><br>
        </small><br>
        <small>{<br>
                 "fromnumber": "91947653xxxx",<br>
                 "tonumber": "9160260xxxxx",<br>
                 "msg": "This is Test Message on Sat Mar 23 11:18:01 IST 2024",<br>
                 "msgid": "3EB05E436733FC8AC987",<br>
                 "fromname": "Rohan",<br>
                 "datetime": "20240323111802"<br>
                }</small> </div>`,
        });
    }

    function showCanvasInfo() {
        Swal.fire({
            html: `
<div style="text-align: left; justify-content: left; font-family: Arial, sans-serif; padding: 10px;">
    <b style="color: #2c3e50; font-size: 18px; margin">Note:</b>
    <ul style="list-style: none; padding: 0; margin: 10px 0;">
        <li style="margin-bottom: 10px;">
            <i class="fas fa-trash-alt" style="color: #e74c3c;"></i>
            <span style="color: #34495e; font-size: 16px;">Mouse Right = <b style="color: #e74c3c;">Delete</b></span>
        </li>
        <li style="margin-bottom: 10px;">
            <i class="fas fa-hand-paper" style="color: #3498db;"></i>
            <span style="color: #34495e; font-size: 16px;">Mouse Left on card = <b style="color: #2ecc71;">Move</b></span>
        </li>
        <li style="margin-bottom: 10px;">
            <i class="fas fa-search-plus" style="color: #f1c40f;"></i>
            <span style="color: #34495e; font-size: 16px;">Ctrl + Wheel = <b style="color: #9b59b6;">Zoom</b></span>
        </li>
        <li style="margin-bottom: 10px;">
            <i class="fas fa-arrows-alt" style="color: #e67e22;"></i>
            <span style="color: #34495e; font-size: 16px;">Mouse Left on canvas + Move = <b style="color: #1abc9c;">Scroll in all directions</b></span>
        </li>
        <li style="margin-bottom: 10px;">
            <i class="fas fa-arrows-alt-v" style="color: #e67e22;"></i>
            <span style="color: #34495e; font-size: 16px;">Mouse Wheel Up & Down = <b style="color: #1abc9c;">Scroll up & down</b></span>
        </li>
        <li style="margin-bottom: 10px;">
            <i class="fas fa-arrows-alt-h" style="color: #e67e22;"></i>
            <span style="color: #34495e; font-size: 16px;">Shift Key + Mouse Wheel = <b style="color: #1abc9c;">Scroll left & right</b></span>
        </li>
        <li style="margin-bottom: 10px;">
            <i class="fas fa-arrow-up" style="color: #1abc9c;"></i>
            <span style="color: #34495e; font-size: 16px;">Arrow Up Key = <b style="color: #1abc9c;">Move Up</b></span>
        </li>
        <li style="margin-bottom: 10px;">
            <i class="fas fa-arrow-down" style="color: #1abc9c;"></i>
            <span style="color: #34495e; font-size: 16px;">Arrow Down Key = <b style="color: #1abc9c;">Move Down</b></span>
        </li>
        <li style="margin-bottom: 10px;">
            <i class="fas fa-arrow-left" style="color: #1abc9c;"></i>
            <span style="color: #34495e; font-size: 16px;">Arrow Left Key = <b style="color: #1abc9c;">Move Left</b></span>
        </li>
        <li>
            <i class="fas fa-arrow-right" style="color: #1abc9c;"></i>
            <span style="color: #34495e; font-size: 16px;">Arrow Right Key = <b style="color: #1abc9c;">Move Right</b></span>
        </li>
    </ul>
</div>
`,
            showCloseButton: false,
            showConfirmButton: true,
            width: '600px',
            padding: '20px',
            background: '#f0f3f4',
            customClass: {
                popup: 'animated fadeInDown'
            }
        });
    }


    var transform = '';

    function showpopup(e) {
        e.target.closest(".drawflow-node").style.zIndex = "9999";
        e.target.children[0].style.display = "block";

        transform = editor.precanvas.style.transform;
        editor.precanvas.style.transform = '';
        editor.precanvas.style.left = editor.canvas_x + 'px';
        editor.precanvas.style.top = editor.canvas_y + 'px';
        console.log(transform);

        editor.editor_mode = "fixed";

    }

    function closemodal(e) {
        e.target.closest(".drawflow-node").style.zIndex = "2";
        e.target.parentElement.parentElement.style.display = "none";
        editor.precanvas.style.transform = transform;
        editor.precanvas.style.left = '0px';
        editor.precanvas.style.top = '0px';
        editor.editor_mode = "edit";
    }

    function changeModule(event) {
        var all = document.querySelectorAll(".menu ul li");
        for (var i = 0; i < all.length; i++) {
            all[i].classList.remove('selected');
        }
        event.target.classList.add('selected');
    }

    function changeMode(option) {

        if (option == 'lock') {
            lock.style.display = 'none';
            unlock.style.display = 'block';
        } else {
            lock.style.display = 'block';
            unlock.style.display = 'none';
        }

    }


    function exportData() {
        const data = JSON.parse(JSON.stringify(editor.export(), (key, value) => {
            if (key === 'html') return undefined; // Exclude the 'html' property
            if (key === 'pos_x') return undefined;
            if (key === 'pos_y') return undefined;
            if (key === 'inputs') return undefined;
            if (key === 'typenode') return undefined;

            return value;
        }, 4));

        Swal.fire({
            title: 'Export',
            html: '<pre><code>' + JSON.stringify(data, null, 4) + '</code></pre>'
        });
    }

    var flowTxt;

    function saveData() {
        document.querySelector('.loader').style.display = 'flex';
        const flowdata = JSON.parse(JSON.stringify(editor.export(), (key, value) => {
            return value;
        }, 4));
        flowTxt = JSON.stringify(flowdata);

        const data = JSON.parse(JSON.stringify(editor.export(), (key, value) => {
            if (key === 'html') return undefined; // Exclude the 'html' property
            if (key === 'pos_x') return undefined;
            if (key === 'pos_y') return undefined;
            if (key === 'inputs') return undefined;
            if (key === 'typenode') return undefined;

            return value;
        }, 4));

        var snd_resp = JSON.stringify(data);

        console.log(snd_resp);
        $.ajax({
            url: "../keywordflow/wabotmasterinfo/saveflowv2",
            type: "POST",
            data: {
                "flowdata": snd_resp,
                "flowtxt": flowTxt,
                "wabotid": wabotid,
                "mediamap": JSON.stringify(Object.fromEntries(mediaMap)),
            },
            success: function (resp) {
                document.querySelector('.loader').style.display = 'none';
                Swal.fire(resp.msg, '', resp.icn);
            },
            error: function (xhr, status, error) {
                document.querySelector('.loader').style.display = 'none';
                Swal.fire(
                    xhr.responseText,
                    '',
                    'error'
                );
            }
        });
    }


</script>


<style>
    :root {
        --border-color: #cacaca;
        --background-color: #ffffff;

        --background-box-title: #f7f7f7;
    }

    html, body {
        margin: 0px;
        padding: 0px;
        width: 100vw;
        height: 100vh;
        overflow: hidden;
        font-family: 'Roboto', sans-serif;
    }

    header {
        height: 66px;
        border-bottom: 1px solid var(--border-color);
        padding-left: 20px;
    }

    header h2 {
        margin: 0px;
        line-height: 66px;
    }

    header a {
        color: black;
    }

    .them-edit-link a {
        text-decoration: none;
    }

    .wrapper {
        width: 100%;
        height: calc(100vh - 67px);
        display: flex;
    }

    .col {
        overflow: auto;
        width: 300px;
        height: 100%;
        border-right: 1px solid var(--border-color);
    }

    .drag-drawflow {
        line-height: 50px;
        border-bottom: 1px solid var(--border-color);
        padding-left: 20px;
        cursor: move;
        user-select: none;
    }

    .menu {
        position: absolute;
        height: 40px;
        display: block;
        background: white;
        width: 100%;
    }

    .menu ul {
        padding: 0px;
        margin: 0px;
        line-height: 40px;
    }

    .menu ul li {
        display: inline-block;
        margin-left: 10px;
        border-right: 1px solid var(--border-color);
        padding-right: 10px;
        line-height: 40px;
        cursor: pointer;
    }

    .menu ul li.selected {
        font-weight: bold;
    }

    .btn-urlinfo {
        color: white;
        border: 1px solid #008884;
        background: mediumseagreen;
        padding: 5px 10px;
        border-radius: 4px;
        cursor: pointer;
    }


    .btn-save {
        float: right;
        position: absolute;
        top: 10px;
        right: 50px;
        color: white;
        /*border: 1px solid #008884;*/
        background: lightseagreen;
        padding: 5px 10px;
        border-radius: 4px;
        cursor: pointer;
        z-index: 5;
    }

    .btn-clear {
        float: right;
        position: absolute;
        top: 10px;
        right: 220px;
        color: white;
        /*border: 1px solid #a80038;*/
        background: #e3195a;
        padding: 5px 10px;
        border-radius: 4px;
        cursor: pointer;
        z-index: 5;
    }

    .btn-back {
        float: right;
        position: absolute;
        top: 10px;
        right: 20px;
        color: white;
        /*border: 1px solid #002c7e;*/
        background: dodgerblue;
        padding: 5px 10px;
        border-radius: 4px;
        cursor: pointer;
        z-index: 5;
    }

    .btn-temp {
        float: right;
        position: absolute;
        top: 10px;
        right: 160px;
        color: white;
        /*border: 1px solid #350c85;*/
        background: mediumpurple;
        padding: 5px 10px;
        border-radius: 4px;
        cursor: pointer;
        z-index: 5;
    }

    .btn-grp {
        float: right;
        position: absolute;
        top: 10px;
        right: 290px;
        color: white;
        /*border: 1px solid #862828;*/
        background: lightcoral;
        padding: 5px 10px;
        border-radius: 4px;
        cursor: pointer;
        z-index: 5;
    }

    .btn-export {
        float: right;
        position: absolute;
        top: 10px;
        right: 330px;
        color: white;
        font-weight: bold;
        border: 1px solid #0e5ba3;
        background: #4ea9ff;
        padding: 5px 10px;
        border-radius: 4px;
        cursor: pointer;
        z-index: 5;
    }

    .swal-wide {
        width: 100% !important;
    }

    .txt-note {
        float: right;
        position: absolute;
        bottom: 10px;
        /*right: 650px;*/
        display: flex;
        font-size: 14px;
        color: red;
        padding: 5px 10px;
        border-radius: 4px;
        z-index: 5;
    }

    .btn-lock {
        float: right;
        position: absolute;
        bottom: 10px;
        right: 140px;
        display: flex;
        font-size: 24px;
        color: white;
        padding: 5px 10px;
        background: #555555;
        border-radius: 4px;
        border-right: 1px solid var(--border-color);
        z-index: 5;
        cursor: pointer;
    }

    .bar-zoom {
        float: right;
        position: absolute;
        bottom: 10px;
        right: 10px;
        display: flex;
        font-size: 24px;
        color: white;
        padding: 5px 10px;
        background: #555555;
        border-radius: 4px;
        border-right: 1px solid var(--border-color);
        z-index: 5;
    }

    .bar-zoom svg {
        cursor: pointer;
        padding-left: 10px;
    }

    .bar-zoom svg:nth-child(1) {
        padding-left: 0px;
    }

    #drawflow {
        position: relative;
        width: calc(100vw - 301px);
        height: 100%;
        background: var(--background-color);
        background-size: 25px 25px;
        background-image: linear-gradient(to right, #f1f1f1 1px, transparent 1px),
        linear-gradient(to bottom, #f1f1f1 1px, transparent 1px);
    }

    @media only screen and (max-width: 768px) {
        .col {
            width: 50px;
        }

        .col .drag-drawflow span {
            display: none;
        }

        #drawflow {
            width: calc(100vw - 51px);
        }
    }

    /* Modal */
    .modal {
        display: none;
        position: fixed;
        z-index: 7;
        left: 0;
        top: 0;
        width: 100vw;
        height: 100vh;
        overflow: auto;
        background-color: rgb(0, 0, 0);
        background-color: rgba(0, 0, 0, 0.7);

    }

    .modal-content {
        position: relative;
        background-color: #fefefe;
        margin: 15% auto; /* 15% from the top and centered */
        padding: 20px;
        border: 1px solid #888;
        width: 400px; /* Could be more or less, depending on screen size */
    }

    /* The Close Button */
    .modal .close {
        color: #aaa;
        float: right;
        font-size: 28px;
        font-weight: bold;
        cursor: pointer;
    }

    @media only screen and (max-width: 768px) {
        .modal-content {
            width: 80%;
        }
    }


    /* Style for button */
    .btn-container {
        display: flex;
        justify-content: center; /* Center horizontally */
        align-items: center; /* Center vertically */
        margin-bottom: 5px;
    }

    /* Define the custom button style */
    .btn {
        color: white; /* Text color */
        /*      border: none; !* Remove border *!
              border-radius: 5px; !* Rounded corners *!
              padding: 5px 10px; !* Padding for size *!
              margin: 5px;
              font-size: 12px; !* Font size *!*/
        cursor: pointer; /* Pointer cursor on hover */
        transition: background-color 0.3s, transform 0.3s, box-shadow 0.3s; /* Smooth transitions */
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Subtle shadow */
    }

    .btn:hover {
        color: white;
        background-color: royalblue; /* Change background on hover */
        transform: translateY(-2px); /* Lift button on hover */
        box-shadow: 0 6px 8px rgba(0, 0, 0, 0.15); /* Darker shadow on hover */
    }

    .btn:active {
        color: white;
        background-color: royalblue; /* Darker background on active */
        transform: translateY(0); /* Reset lift on active */
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1); /* Lighter shadow on active */
    }


    .loader {
        display: none; /* Hide loader initially */
        position: fixed;
        z-index: 9999;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(255, 255, 255, 0.8);
        text-align: center;
        align-items: center;
        justify-content: center;
    }

    .loader img {
        width: 100px;
        height: 100px;
    }

    .card {
        border-radius: 12px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    .card-body, .card-footer {
        padding: 5px;
    }


</style>
</body>
</html>