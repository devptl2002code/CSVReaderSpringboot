<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Keyword Flow</title>

    <script src="https://cdn.jsdelivr.net/gh/jerosoler/Drawflow/dist/drawflow.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.13.0/js/all.min.js"
            integrity="sha256-KzZiKy0DWYsnwMF+X1DvQngQ2/FxF7MF3Ff72XcpuPs=" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/jerosoler/Drawflow@0.0.48/dist/drawflow.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.13.0/css/all.min.css"
          integrity="sha256-h20CPZ0QyXlBuAw7A+KluUYx/3pK+c7lYEpqLTlxjYQ=" crossorigin="anonymous"/>
    <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@9"></script>
    <script src="https://unpkg.com/micromodal/dist/micromodal.min.js"></script>

    <script src="../assets/js/libs/jquery-3.1.1.min.js"></script>
    <link href="../assets/css/select2-4.1.0.min.css" rel="stylesheet"/>
    <script src="../assets/plugins/select2/select2-4.1.0.min.js"></script>

</head>
<body>

<header>
    <h2>Chatbot Flow</h2>
    <a href="../wa/addWaTemplate" class="btn-temp" target="_blank">Add Template </a>
    <a href="../sms/groupmaster" class="btn-grp" target="_blank">Add Group </a>
    <a href='../wa/wabotmasterv4' target='_self' class="btn-back" title='Chatbot manager report'>Report</a>
</header>
<input type="hidden" id="wabotid" name="wabotid" value="<%=request.getParameter("wabotid")%>"/>
<div class="wrapper">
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

    </div>
    <div class="col-right">
        <div class="menu">
            <ul>
                <li onclick="editor.changeModule('Home'); changeModule(event);" class="selected">Create Keywords Flow
                </li>
            </ul>
        </div>
        <div id="drawflow" ondrop="drop(event)" ondragover="allowDrop(event)">

            <%--            <div class="btn-export" onclick="exportData()">Export</div>--%>
            <div class="btn-save" onclick="saveData()">Save Chatbot Flow</div>
            <div class="btn-clear" onclick="editor.clearModuleSelected()" title='Clear all content'>Clear</div>
            <div class="txt-note"><b>Note: </b> &nbsp; [Mouse Right = Delete] &nbsp; [Mouse Left = Move] &nbsp; [Ctrl +
                Wheel = Zoom]
            </div>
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

    var id = document.getElementById("drawflow");
    const editor = new Drawflow(id);
    editor.reroute = true;

    var wabotid = $('#wabotid').val();
    $.ajax({
        url: "../wachat/get/flowtxt/" + wabotid,
        method: "GET",
        success: function (data) {
            console.log("get flowtxt data: " + JSON.stringify(data));

            editor.drawflow = data;
            editor.start();
            loadOptions();

            setTimeout(function () {
                selectValues(data);
            }, 2000);
        },
        error: function (xhr, status, error) {
            editor.drawflow = {
                "drawflow": {
                    "Home": {
                        "data": {
                            "1": {
                                "id": 1,
                                "name": "textarea",
                                "data": {"keyword": "", "keyaction": "TEXT", "actiontext": ""},
                                "class": "textarea",
                                "html": "\n                <div>\n                    <div class=\"title-box\" style=\"background-color: #a2ccef\">\n                        <svg xmlns=\"http://www.w3.org/2000/svg\" width=\"16\" height=\"16\" fill=\"currentColor\"\n                             class=\"bi bi-justify-left\" viewBox=\"0 0 16 16\">\n                            <path fill-rule=\"evenodd\"\n                                  d=\"M2 12.5a.5.5 0 0 1 .5-.5h7a.5.5 0 0 1 0 1h-7a.5.5 0 0 1-.5-.5m0-3a.5.5 0 0 1 .5-.5h11a.5.5 0 0 1 0 1h-11a.5.5 0 0 1-.5-.5m0-3a.5.5 0 0 1 .5-.5h11a.5.5 0 0 1 0 1h-11a.5.5 0 0 1-.5-.5m0-3a.5.5 0 0 1 .5-.5h11a.5.5 0 0 1 0 1h-11a.5.5 0 0 1-.5-.5\"/>\n                        </svg> &nbsp; Text Reply\n                    </div>\n                    <div class=\"box\"  style=\"background-color: #CBE4F9\">\n                        <input type=\"text\" df-keyword placeholder=\"Keyword\"><br><br>\n                        <textarea df-actiontext placeholder=\"Enter text\"></textarea>\n                    </div>\n                </div>\n            ",
                                "typenode": false,
                                "inputs": {"input_1": {"connections": []}},
                                "outputs": {"output_1": {"connections": []}},
                                "pos_x": 106,
                                "pos_y": 231
                            }
                        }
                    }
                }
            };
            editor.start();
            loadOptions();
        }
    });


    // find node id and set action text of that node
    function selectValues(data) {
        Object.values(data.drawflow.Home.data).forEach(node => {
            // Check if the node is a template or group
            if (node.name === "template" || node.name === "group") {
                var actionText = node.data.actiontext;
                $('.wa' + node.name).val(actionText);
                console.log("[Node_Id:" + node.id + "]  [Key_Action:" + node.name + "]  [Action_Text : " + actionText + "]");
            }
        });
    }


    async function loadOptions() {
        try {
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
            $('.watemplate').html(templateOptions);

            const groupData = await $.ajax({
                url: "../report/groupmaster/getall",
                dataType: 'json'
            });
            var groupOptions = '';
            groupData.results.forEach(function (item) {
                groupOptions += '<option value="' + item.id + '">' + item.text + '</option>';
            });
            $('.wagroup').html(groupOptions);

        } catch (error) {
            console.error('Error loading options:', error);
        }
    }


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
                var textarea = `
                <div>
                    <div class="title-box" style="background-color: #a2ccef">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                             class="bi bi-justify-left" viewBox="0 0 16 16">
                            <path fill-rule="evenodd"
                                  d="M2 12.5a.5.5 0 0 1 .5-.5h7a.5.5 0 0 1 0 1h-7a.5.5 0 0 1-.5-.5m0-3a.5.5 0 0 1 .5-.5h11a.5.5 0 0 1 0 1h-11a.5.5 0 0 1-.5-.5m0-3a.5.5 0 0 1 .5-.5h11a.5.5 0 0 1 0 1h-11a.5.5 0 0 1-.5-.5m0-3a.5.5 0 0 1 .5-.5h11a.5.5 0 0 1 0 1h-11a.5.5 0 0 1-.5-.5"/>
                        </svg> &nbsp; Text Reply
                    </div>
                    <div class="box"  style="background-color: #CBE4F9">
                        <input type="text" df-keyword placeholder="Keyword"><br><br>
                        <textarea df-actiontext placeholder="Enter text"></textarea>
                    </div>
                </div>
            `;
                editor.addNode('textarea', 1, 1, pos_x, pos_y, 'textarea', {
                    "keyword": '',
                    "keyaction": "TEXT",
                    "actiontext": ''
                }, textarea);
                break;


            case 'template':
                var template = `
                        <div>
                            <div class="title-box" style="background-color: #c8b5f1">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                                     class="bi bi-file-earmark-post" viewBox="0 0 16 16">
                                    <path d="M14 4.5V14a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V2a2 2 0 0 1 2-2h5.5zm-3 0A1.5 1.5 0 0 1 9.5 3V1H4a1 1 0 0 0-1 1v12a1 1 0 0 0 1 1h8a1 1 0 0 0 1-1V4.5z"/>
                                    <path d="M4 6.5a.5.5 0 0 1 .5-.5h7a.5.5 0 0 1 .5.5v7a.5.5 0 0 1-.5.5h-7a.5.5 0 0 1-.5-.5zm0-3a.5.5 0 0 1 .5-.5H7a.5.5 0 0 1 0 1H4.5a.5.5 0 0 1-.5-.5"/>
                                </svg> &nbsp; Template
                            </div>
                            <div class="box" style="background-color: #D6CDEA">
                               <input type="text" df-keyword placeholder="Keyword"><br><br>
                                <select df-actiontext class="form-control mt-3 watemplate" style="width: 100%">
                                </select>
                            </div>
                        </div>
                    `;

                editor.addNode('template', 1, 0, pos_x, pos_y, 'template', {
                    "keyword": '',
                    "keyaction": "TEMPLATE",
                    "actiontext": ''
                }, template);

                $.ajax({
                    url: "../wapp/report/template/getall",
                    dataType: 'json',
                    success: function (data) {
                        var options;
                        data.results.forEach(function (item) {
                            options += '<option value="' + item.id + '">' + item.text + '</option>';
                        });
                        $('.watemplate').html(options);

                        // Fetch official templates after report templates are fetched
                        $.get("../wapp/select/officaltemplate/getall", function (officialData) {
                            var officialOptions = '';
                            officialData.results.forEach(function (item) {
                                officialOptions += '<option value="' + item.id + '">' + item.text + '</option>';
                            });
                            $('.watemplate').append(officialOptions);
                        });
                    },
                    error: function (xhr, status, error) {
                        console.error(status, error);
                    }
                });

                break;


            case 'group':
                var group = `
            <div>
                <div class="title-box"  style="background-color: #f5bebb">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-people-fill"
                         viewBox="0 0 16 16">
                        <path d="M7 14s-1 0-1-1 1-4 5-4 5 3 5 4-1 1-1 1zm4-6a3 3 0 1 0 0-6 3 3 0 0 0 0 6m-5.784 6A2.24 2.24 0 0 1 5 13c0-1.355.68-2.75 1.936-3.72A6.3 6.3 0 0 0 5 9c-4 0-5 3-5 4s1 1 1 1zM4.5 8a2.5 2.5 0 1 0 0-5 2.5 2.5 0 0 0 0 5"/>
                    </svg> &nbsp;Add to Group
                </div>
                <div class="box"  style="background-color: #F9D8D6">
                        <input type="text" df-keyword placeholder="Keyword"><br><br>
                        <select df-actiontext class="form-control mt-3 wagroup" style="width: 100%">
                        </select>
                </div>
            </div>
        `;
                editor.addNode('group', 1, 0, pos_x, pos_y, 'group', {
                    "keyword": '',
                    "keyaction": "GROUP",
                    "actiontext": ""
                }, group);
                $.ajax({
                    url: "../report/groupmaster/getall",
                    dataType: 'json',
                    success: function (data) {
                        var options;
                        data.results.forEach(function (item) {
                            options += '<option value="' + item.id + '">' + item.text + '</option>';
                        });
                        $('.wagroup').html(options);
                    },
                    error: function (xhr, status, error) {
                        console.error(status, error);
                    }
                });

                break;


            case 'forwordurl':
                var forwordurl = `
                <div>
                    <div class="title-box" style="background-color: #d3eaa6">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-link-45deg"
                             viewBox="0 0 16 16">
                            <path d="M4.715 6.542 3.343 7.914a3 3 0 1 0 4.243 4.243l1.828-1.829A3 3 0 0 0 8.586 5.5L8 6.086a1 1 0 0 0-.154.199 2 2 0 0 1 .861 3.337L6.88 11.45a2 2 0 1 1-2.83-2.83l.793-.792a4 4 0 0 1-.128-1.287z"/>
                            <path d="M6.586 4.672A3 3 0 0 0 7.414 9.5l.775-.776a2 2 0 0 1-.896-3.346L9.12 3.55a2 2 0 1 1 2.83 2.83l-.793.792c.112.42.155.855.128 1.287l1.372-1.372a3 3 0 1 0-4.243-4.243z"/>
                        </svg> &nbsp; Forward URL
                    </div>
                    <div class="box" style="background-color: #EFF9DA">
                       <input type="text" df-keyword placeholder="Keyword"><br><br>
                <!--        <input type="text" df-actiontext placeholder="Enter URL">-->
                        <textarea df-actiontext placeholder="Enter HTTP URL"></textarea><br>
                        <button class="btn-urlinfo" onclick="showForwordUrlInfo()" title="Info of create JSON Webhook">Info</button>
                    </div>
                </div>

            `;

                editor.addNode('forwordurl', 1, 0, pos_x, pos_y, 'forwordurl', {
                    "keyword": '',
                    "keyaction": "FORWORDURL",
                    "actiontext": ''
                }, forwordurl);
                break;

            default:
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
            url: "../wachat/wabotmasterinfo/saveflow",
            type: "POST",
            data: {
                "flowdata": snd_resp,
                "flowtxt": flowTxt,
                "wabotid": wabotid,
            },
            success: function (resp) {
                Swal.fire(resp.msg, '', resp.icn);

                // reset form data
                document.getElementById("frm_register_wabot").reset();
                $wabotmastertbl.bootstrapTable('refresh');
            },
            error: function (xhr, status, error) {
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
        border: 1px solid #008884;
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
        border: 1px solid #a80038;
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
        right: 50px;
        color: white;
        border: 1px solid #002c7e;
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
        right: 130px;
        color: white;
        border: 1px solid #350c85;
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
        right: 260px;
        color: white;
        border: 1px solid #862828;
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
        right: 650px;
        display: flex;
        font-size: 16px;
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
        height: calc(100% - 50px);
        top: 40px;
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


    /* Editing Drawflow */

    .drawflow .drawflow-node {
        background: var(--background-color);
        border: 1px solid var(--border-color);
        -webkit-box-shadow: 0 2px 15px 2px var(--border-color);
        box-shadow: 0 2px 15px 2px var(--border-color);
        padding: 0px;
        width: 280px;
    }

    .drawflow .drawflow-node.selected {
        background: white;
        border: 1px solid #4ea9ff;
        -webkit-box-shadow: 0 2px 20px 2px #4ea9ff;
        box-shadow: 0 2px 20px 2px #4ea9ff;
    }

    .drawflow .drawflow-node.selected .title-box {
        color: #22598c;
        /*border-bottom: 1px solid #4ea9ff;*/
    }

    .drawflow .connection .main-path {
        stroke: #4ea9ff;
        stroke-width: 3px;
    }

    .drawflow .drawflow-node .input, .drawflow .drawflow-node .output {
        height: 15px;
        width: 15px;
        border: 2px solid var(--border-color);
    }

    .drawflow .drawflow-node .input:hover, .drawflow .drawflow-node .output:hover {
        background: #4ea9ff;
    }

    .drawflow .drawflow-node .output {
        right: 10px;
    }

    .drawflow .drawflow-node .input {
        left: -10px;
        background: white;
    }

    .drawflow > .drawflow-delete {
        border: 2px solid red;
        background: rgb(255, 208, 208);
        color: red;
        -webkit-box-shadow: 0 2px 20px 2px red;
        box-shadow: 0 2px 20px 2px rgba(255, 0, 0, 0.67);
    }

    .drawflow-delete {
        border: 2px solid red;
        background: rgb(255, 208, 208);
        color: red;
        -webkit-box-shadow: 0 2px 20px 2px red;
        box-shadow: 0 2px 20px 2px rgba(255, 0, 0, 0.67);
    }

    .drawflow-node .title-box {
        height: 50px;
        line-height: 50px;
        background: var(--background-box-title);
        border-bottom: 1px solid #e9e9e9;
        border-radius: 4px 4px 0px 0px;
        padding-left: 10px;
    }

    .drawflow .title-box svg {
        position: initial;
    }

    .drawflow-node .box {
        padding: 10px 20px 20px 20px;
        font-size: 14px;
        color: #555555;

    }

    .drawflow-node .box p {
        margin-top: 5px;
        margin-bottom: 5px;
    }

    .drawflow-node.welcome {
        width: 250px;
    }

    .drawflow-node.slack .title-box {
        border-radius: 4px;
    }

    .drawflow-node input, .drawflow-node select, .drawflow-node textarea {
        border-radius: 4px;
        border: 1px solid var(--border-color);
        height: 30px;
        line-height: 30px;
        font-size: 16px;
        width: 230px;
        color: #555555;
    }

    .drawflow-node textarea {
        height: 100px;
    }


    .drawflow-node.personalized {
        background: red;
        height: 200px;
        text-align: center;
        color: white;
    }

    .drawflow-node.personalized .input {
        background: yellow;
    }

    .drawflow-node.personalized .output {
        background: green;
    }

    .drawflow-node.personalized.selected {
        background: blue;
    }

    .drawflow .connection .point {
        stroke: var(--border-color);
        stroke-width: 2;
        fill: white;
        transform: translate(-9999px, -9999px);
    }

    .drawflow .connection .point.selected, .drawflow .connection .point:hover {
        fill: #4ea9ff;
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
</style>
</body>
</html>