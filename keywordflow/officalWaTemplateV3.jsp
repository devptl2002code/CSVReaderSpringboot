<div class="container-fluid">

    <%-- Adding Sending Flow btn --%>
    <div class="row">
        <div class="col-xl-8 col-lg-8 col-md-6 col-sm-12">

            <div class="card">
                <div class="card-header">
                    <div class="row">
                        <div class="col-md-10 col-sm-12">
                            <h5><img src="../../img/message-icon.svg" height="50"> Offical Wapp Template
                                <button class="btn btn-warning btn-sm"
                                        onclick="loadpage('wa/officalWaTemplateReport')">Manage Official
                                    Templates
                                </button>
                            </h5>
                        </div>
                    </div>

                </div>
                <div class="card-body">
                    <form id="frm_offWaTemp">
                        <div class="row">
                            <div class="form-group col-xl-4 col-lg-12 col-md-12 col-sm-12 mb-2">
                                <label>Template Name:</label>
                                <input rows="4" class="form-control col-12 col-sm-12"
                                       placeholder="eg, abc_123, abc, 123_abc, etc ..."
                                       type="text" id="templatename" name="templatename"
                                       oninput="validateTemplateName(this)">
                            </div>

                            <div class="col-xl-4 col-lg-6 col-md-6 col-sm-12 mb-2">
                                <label> Select Language:</label>
                                <div class="input-group">
                                    <select class="form-control" id="lang"
                                            name="lang">
                                        <option value="af">Afrikaans</option>
                                        <option value="sq">Albanian</option>
                                        <option value="ar">Arabic</option>
                                        <option value="az">Azerbaijani</option>
                                        <option value="bn">Bengali</option>
                                        <option value="bg">Bulgarian</option>
                                        <option value="ca">Catalan</option>
                                        <option value="zh_CN">Chinese (CHN)</option>
                                        <option value="zh_HK">Chinese (HKG)</option>
                                        <option value="zh_TW">Chinese (TAI)</option>
                                        <option value="hr">Croatian</option>
                                        <option value="cs">Czech</option>
                                        <option value="da">Danish</option>
                                        <option value="nl">Dutch</option>
                                        <option value="en" selected>English</option>
                                        <option value="en_GB">English (UK)</option>
                                        <option value="en_US">English (US)</option>
                                        <option value="et">Estonian</option>
                                        <option value="fil">Filipino</option>
                                        <option value="fi">Finnish</option>
                                        <option value="fr">French</option>
                                        <option value="ka">Georgian</option>
                                        <option value="de">German</option>
                                        <option value="el">Greek</option>
                                        <option value="gu">Gujarati</option>
                                        <option value="ha">Hausa</option>
                                        <option value="he">Hebrew</option>
                                        <option value="hi">Hindi</option>
                                        <option value="hu">Hungarian</option>
                                        <option value="id">Indonesian</option>
                                        <option value="ga">Irish</option>
                                        <option value="it">Italian</option>
                                        <option value="ja">Japanese</option>
                                        <option value="kn">Kannada</option>
                                        <option value="kk">Kazakh</option>
                                        <option value="rw_RW">Kinyarwanda</option>
                                        <option value="ko">Korean</option>
                                        <option value="ky_KG">Kyrgyz (Kyrgyzstan)</option>
                                        <option value="lo">Lao</option>
                                        <option value="lv">Latvian</option>
                                        <option value="lt">Lithuanian</option>
                                        <option value="mk">Macedonian</option>
                                        <option value="ms">Malay</option>
                                        <option value="ml">Malayalam</option>
                                        <option value="mr">Marathi</option>
                                        <option value="nb">Norwegian</option>
                                        <option value="fa">Persian</option>
                                        <option value="pl">Polish</option>
                                        <option value="pt_BR">Portuguese (BR)</option>
                                        <option value="pt_PT">Portuguese (POR)</option>
                                        <option value="pa">Punjabi</option>
                                        <option value="ro">Romanian</option>
                                        <option value="ru">Russian</option>
                                        <option value="sr">Serbian</option>
                                        <option value="sk">Slovak</option>
                                        <option value="sl">Slovenian</option>
                                        <option value="es">Spanish</option>
                                        <option value="es_AR">Spanish (ARG)</option>
                                        <option value="es_ES">Spanish (SPA)</option>
                                        <option value="es_MX">Spanish (MEX)</option>
                                        <option value="sw">Swahili</option>
                                        <option value="sv">Swedish</option>
                                        <option value="ta">Tamil</option>
                                        <option value="te">Telugu</option>
                                        <option value="th">Thai</option>
                                        <option value="tr">Turkish</option>
                                        <option value="uk">Ukrainian</option>
                                        <option value="ur">Urdu</option>
                                        <option value="uz">Uzbek</option>
                                        <option value="vi">Vietnamese</option>
                                        <option value="zu">Zulu</option>
                                    </select>
                                </div>
                            </div>

                            <div class="col-xl-4 col-lg-6 col-md-6 col-sm-12 mb-2">
                                <label> Select Category:</label>
                                <div class="input-group">
                                    <select class="form-control" id="category"
                                            name="category">
                                        <option value="MARKETING">Marketing
                                        </option>
                                        <option value="UTILITY">Utility
                                        </option>
                                        <option value="AUTHENTICATION">Authentication
                                        </option>
                                    </select>
                                </div>
                            </div>

                        </div>


                        <div class="row">
                            <div class="col-xl-4 col-lg-6 col-md-12 col-sm-12 mt-2">


                                <div class="card">
                                    <div class="card-header"> Sample Media<small style="color:red;">(Max
                                        file size 8
                                        MB.)</small></div>
                                    <div class="card-body" style="background-color:#f1f0ef"><input
                                            type="file" name="file" id="mediaFileInput"/></div>
                                </div>


                            </div>
                            <div class="col-xl-8 col-lg-6 col-md-12 col-sm-12 mt-2">

                                <div class="card">
                                    <div class="card-header">Message<small style="color:red;">(Max 1024
                                        Characters)</small>
                                        <a id="btn_addvarriable" class="btn btn-info btn-sm ml-4 shadow-none">Add
                                            Variable</a>
                                        <a id="bold_txt" class="btn btn-light btn-sm ml-2 shadow-none"
                                           title="Bold Text">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="10" height="10"
                                                 fill="currentColor" class="bi bi-type-bold" viewBox="0 0 16 16">
                                                <path d="M8.21 13c2.106 0 3.412-1.087 3.412-2.823 0-1.306-.984-2.283-2.324-2.386v-.055a2.176 2.176 0 0 0 1.852-2.14c0-1.51-1.162-2.46-3.014-2.46H3.843V13zM5.908 4.674h1.696c.963 0 1.517.451 1.517 1.244 0 .834-.629 1.32-1.73 1.32H5.908V4.673zm0 6.788V8.598h1.73c1.217 0 1.88.492 1.88 1.415 0 .943-.643 1.449-1.832 1.449H5.907z"/>
                                            </svg>
                                        </a>
                                        <a id="italic_txt" class="btn btn-light btn-sm ml-2 shadow-none"
                                           title="Italic Text">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="10" height="10"
                                                 fill="currentColor" class="bi bi-type-italic" viewBox="0 0 16 16">
                                                <path d="M7.991 11.674 9.53 4.455c.123-.595.246-.71 1.347-.807l.11-.52H7.211l-.11.52c1.06.096 1.128.212 1.005.807L6.57 11.674c-.123.595-.246.71-1.346.806l-.11.52h3.774l.11-.52c-1.06-.095-1.129-.211-1.006-.806z"/>
                                            </svg>
                                        </a>
                                        <a id="Strikethrough_txt" class="btn btn-light btn-sm ml-2 shadow-none"
                                           title="Strikethrough Text">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="10" height="10"
                                                 fill="currentColor" class="bi bi-type-strikethrough"
                                                 viewBox="0 0 16 16">
                                                <path d="M6.333 5.686c0 .31.083.581.27.814H5.166a2.8 2.8 0 0 1-.099-.76c0-1.627 1.436-2.768 3.48-2.768 1.969 0 3.39 1.175 3.445 2.85h-1.23c-.11-1.08-.964-1.743-2.25-1.743-1.23 0-2.18.602-2.18 1.607zm2.194 7.478c-2.153 0-3.589-1.107-3.705-2.81h1.23c.144 1.06 1.129 1.703 2.544 1.703 1.34 0 2.31-.705 2.31-1.675 0-.827-.547-1.374-1.914-1.675L8.046 8.5H1v-1h14v1h-3.504c.468.437.675.994.675 1.697 0 1.826-1.436 2.967-3.644 2.967"/>
                                            </svg>
                                        </a>
                                    </div>
                                    <div class="card-body p-0"><textarea maxlength="1024" rows="5"
                                                                         class="form-control" id="msg"
                                                                         name="msg" style="height: fit-content"
                                                                         placeholder="Enter variable names inside {{ }}. eg, {{1}}, {{2}}, etc ..."
                                                                         type="text"></textarea></div>
                                </div>


                            </div>
                            <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 mt-2">
                                <div id="dynamicFields"></div>
                            </div>

                        </div>


                        <div class="row mt-2">
                            <div class="col-xl-3 col-lg-6 col-md-6 col-sm-6">
                                <label class="form-label">Buttons: <small>(Optional)</small></label>
                                <div class="input-group">
                                    <select class="form-control" id="actionbtns"
                                            name="actionbtns">
                                        <option value="None" selected>None
                                        </option>
                                        <option value="CallToAction">Call to action
                                        </option>
                                        <option value="QuickReply">Quick reply
                                        </option>
                                        <option value="FLOW">Flow
                                        </option>
                                    </select>
                                </div>
                            </div>
                            <div id="div_quickreply" class="col-xl-9 col-lg-12 col-md-12 col-sm-12">
                                <div class="row">
                                    <label>(Create up to 3 buttons that let customers respond to your message or take
                                        action.)</label>
                                    <div class="col-xl-4 col-lg-4 col-md-2 col-sm-6">

                                        <button id="AddButton" class="form-control btn btn-success"
                                                type="button"> Add
                                            button
                                        </button>
                                    </div>
                                    <div class="col-xl-8 col-lg-8 col-md-10 col-sm-12">
                                        <div id="div_addnewbtn"></div>
                                    </div>
                                </div>
                            </div>
                            <div id="div_calltoaction" class="col-xl-9 col-lg-12 col-md-12 col-sm-12">
                                <label>Call to Action:</label>
                                <div class="row">
                                    <div class="col-xl-9 col-lg-12 col-md-12 col-sm-12 mb-2">
                                        <div class="input-group">
                                            <div class="input-group-prepend">
                                                <input type="text" class="form-control"
                                                       style="background-color: mediumpurple; color: white; border-radius: unset"
                                                       id="cbtncap" placeholder="type to edit"
                                                       value="Call Now">
                                            </div>
                                            <input type="text" class="form-control" id="callno"
                                                   placeholder="10 Digit number">
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-12"><label class="form-label">URL Type:</label>
                                    </div>
                                    <div class="col-xl-3 col-lg-6 col-sm-12 mb-2">
                                        <select class="form-control" id="urltype"
                                                name="urltype">
                                            <option value="static" selected>Static
                                            </option>
                                            <option value="dynamic">Dynamic
                                            </option>
                                        </select>
                                    </div>
                                    <div class="col-xl-9 col-lg-12 col-md-12 col-sm-12 mb-2">
                                        <div class="input-group">
                                            <div class="input-group-prepend">
                                                <input type="text" class="form-control"
                                                       placeholder="type to edit"
                                                       style="background-color: lightcoral; color: white; border-radius: unset"
                                                       id="lcap"
                                                       value="Visit Now">
                                            </div>
                                            <input type="text" class="form-control" id="link"
                                                   placeholder="http://">
                                        </div>
                                    </div>
                                </div>
                                <div id="div_dynamic_url" class="row">
                                    <div class="col-12 mb-2">
                                        <label for="dynamicurl">Add Sample URL:
                                            <span class="text-danger">
                                                            <i> Example: Enter Full URL for <span
                                                                    id="span_dynamic_url"></span>/{{1}}</i>
                                                        </span>
                                        </label>
                                        <div>
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text bg-light">{{1}}:</span>
                                                </div>
                                                <input type="text" class="form-control" id="dynamicurl"
                                                       placeholder="Enter dynamic value of {{1}}">
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            </div>
                            <div id="div_flow" class="col-xl-9 col-lg-12 col-md-12 col-sm-12">
                                <div class="row mb-2">
                                    <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12">
                                        <div id="div_flow_text" class="mb-2">
                                            <label class="form-label">Flow Text:</label>
                                            <input type="text" id="flow_text" class="form-control"
                                                   placeholder="Enter Flow Text (eg, Open flow!)"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="row mb-2">
                                    <div class="col-xl-4 col-lg-6 col-md-12 col-sm-12">
                                        <label class="form-label">Flow Action:</label>
                                        <div class="input-group">
                                            <select class="form-control" id="flow_action"
                                                    name="flow_action">
                                                <option value="navigate" selected>Navigate
                                                </option>
                                                <option value="data_exchange">Data Exchange
                                                </option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-xl-8 col-lg-6 col-md-12 col-sm-12">
                                        <div id="div_navigate_screen" class="mb-2">
                                            <label class="form-label">Navigate Screen:</label>
                                            <input type="text" id="navigate_screen" class="form-control"
                                                   placeholder="Enter Screen name (eg, WELCOME_SCREEN)"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="row mb-2">
                                    <div class="col-xl-4 col-lg-6 col-md-12 col-sm-12">
                                        <label class="form-label">Flow Content Type:</label>
                                        <div class="input-group">
                                            <select class="form-control" id="flow_type"
                                                    name="flow_type">
                                                <option value="none" selected>None
                                                </option>
                                                <option value="type_flow_id">Flow ID
                                                </option>
                                                <option value="type_flow_name">Flow Name
                                                </option>
                                                <option value="type_flow_json">Flow JSON
                                                </option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-xl-8 col-lg-6 col-md-12 col-sm-12">
                                        <div id="div_flow_id" class="mb-2">
                                            <label class="form-label">Flow ID:</label>
                                            <input type="text" id="flow_id" class="form-control"
                                                   placeholder="Enter Flow ID"/>
                                        </div>
                                        <div id="div_flow_name" class="mb-2">
                                            <label class="form-label">Flow Name:</label>
                                            <input type="text" id="flow_name" class="form-control"
                                                   placeholder="Enter Flow Name"/>
                                        </div>
                                        <div id="div_flow_json" class="mb-2">
                                            <label class="form-label">Flow JSON:
                                                <a class="btn btn-primary btn-sm py-1"
                                                   href="https://developers.facebook.com/docs/whatsapp/flows/playground"
                                                   target="_blank" title="click here to generate flow json">Click to
                                                    generate JSON
                                                </a>
                                            </label>
                                            <textarea rows="10" style="height: fit-content" type="text" id="flow_json"
                                                      class="form-control" placeholder="Enter Flow JSON"></textarea>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>


                        <div class="row mt-2">
                            <div class="input-group">
                                            <span class="input-group-text"
                                                  id="basic-addon1">Footer<small>(Optional)</small></span>
                                <input class="form-control" id="footer" name="footer" type="text"
                                       maxlength="60"/>
                            </div>
                        </div>


                        <div class="row" hidden>

                            <div class="col-xl-2 col-lg-4 col-md-4 col-sm-12 mb-4">
                                <input type="text" class="form-control"
                                       style="background-color: lightseagreen; color: white"
                                       id="btn3cap"
                                       value="Whatsapp Now">
                            </div>
                            <div class="col-xl-3 col-lg-8 col-md-8 col-sm-12 mb-4">
                                <input type="text" class="form-control" id="btn3numb"
                                       placeholder="10 Digit number">
                            </div>
                            <div class="col-xl-7 col-lg-12 col-md-12 col-sm-12">
                                <input type="text" class="form-control" id="btn3msg" value="Hii"
                                       placeholder="Whatsapp message">
                            </div>
                        </div>

                        <div class="row mt-3">
                            <div class="col-xl-3 col-lg-3 col-md-5 col-sm-10 mb-2" style="margin: auto">
                                <button class="btn btn-primary btn-lg" id="btnsndnow" type="button"
                                        onclick="saveTemplate()">Save Templates
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

        </div>

        <div id="mobilePreviewOfTemplate" class=" col-xl-3 col-lg-4 col-md-6 col-sm-12 mt-3">
            <div id="prv_card" class="card shadow">
                <div class="mobile-header" style="background-color: #075E54; border-color: #075E54">
                    <div class="clock ml-3" id="liveTime"></div>
                    <div class="camera">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="black"
                             class="bi bi-circle-fill" viewBox="0 0 16 16">
                            <circle cx="8" cy="8" r="8"/>
                        </svg>
                    </div>
                    <div class="icn-group">
                        <div class="icn signals"></div>
                        <div class="icn battery" id="batteryIcon"></div>
                    </div>
                </div>
                <div class="card-header" style="background-color: #128C7E; border-color: #128C7E">
                    <img src="../../img/mobile/default_propic.svg" height="40" width="40">
                    <b> Demo <span id="pre_tempname"></span> </b>
                </div>

                <div class="m-3 chat-container">
                    <div class="chat-bubble mt-3 ">
                        <div id="div_prv_atts"></div>
                        <p id="pre_msg">Preview of Message</p>
                        <div class="mt-3">
                            <p id="pre_footer" style="font-size: small;"></p>
                            <p id="prv_livetime" class="d-flex justify-content-end"></p>
                        </div>
                    </div>


                    <div id="div_prv_call" class="chat-bubble mt-2"
                         style="font-weight: bold; text-align: center;">
                        <p>
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="dodgerblue"
                                 class="bi bi-telephone-fill" viewBox="0 0 16 16">
                                <path fill-rule="evenodd"
                                      d="M1.885.511a1.745 1.745 0 0 1 2.61.163L6.29 2.98c.329.423.445.974.315 1.494l-.547 2.19a.68.68 0 0 0 .178.643l2.457 2.457a.68.68 0 0 0 .644.178l2.189-.547a1.75 1.75 0 0 1 1.494.315l2.306 1.794c.829.645.905 1.87.163 2.611l-1.034 1.034c-.74.74-1.846 1.065-2.877.702a18.6 18.6 0 0 1-7.01-4.42 18.6 18.6 0 0 1-4.42-7.009c-.362-1.03-.037-2.137.703-2.877z"/>
                            </svg>
                            <span id="pre_cbtncap" style="color: dodgerblue"></span>
                        </p>
                    </div>
                    <div id="div_prv_lnk" class="chat-bubble mt-1"
                         style="font-weight: bold; text-align: center;">
                        <p>
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="dodgerblue"
                                 class="bi bi-box-arrow-up-right" viewBox="0 0 16 16">
                                <path fill-rule="evenodd"
                                      d="M8.636 3.5a.5.5 0 0 0-.5-.5H1.5A1.5 1.5 0 0 0 0 4.5v10A1.5 1.5 0 0 0 1.5 16h10a1.5 1.5 0 0 0 1.5-1.5V7.864a.5.5 0 0 0-1 0V14.5a.5.5 0 0 1-.5.5h-10a.5.5 0 0 1-.5-.5v-10a.5.5 0 0 1 .5-.5h6.636a.5.5 0 0 0 .5-.5"/>
                                <path fill-rule="evenodd"
                                      d="M16 .5a.5.5 0 0 0-.5-.5h-5a.5.5 0 0 0 0 1h3.793L6.146 9.146a.5.5 0 1 0 .708.708L15 1.707V5.5a.5.5 0 0 0 1 0z"/>
                            </svg>
                            <span id="pre_lcap" style="color: dodgerblue"></span>
                        </p>
                    </div>

                    <div id="div_prv_addbtns" class="chat-bubble2 mt-2">
                    </div>

                </div>

            </div>
        </div>

    </div>
</div>

<script type="text/javascript" src="../../assets/js/apps/whatsapp/officalWaTemplateV3.js?v=${version}"></script>


<%--js and css file of mobile preview--%>
<link rel="stylesheet" href="../../assets/css/apps/mobilepreview.css"/>
<script type="text/javascript" src="../../assets/js/apps/whatsapp/offTempMobPreview.js?v=${version}"></script>

<style>
    #prv_card {
        background-image: url('../../img/mobile/whatsapp_bg_light.png');
        background-size: cover;
        background-position: center;
    }

    .icn.signals {
        background: url('../../img/mobile/signals.svg');
        background-size: contain;
        width: 24px;
        height: 24px;
        margin-right: 10px;
    }

    .icn.battery {
        background: url('../../img/mobile/battery-half.svg');
        background-size: contain;
        width: 24px;
        height: 24px;
        margin-right: 10px;
    }
</style>


<script>
    function openInNewTab(url) {
        var win = window.open(url, '_self');
        win.focus();
    }

    function validateTemplateName(input) {
        var value = input.value;
        var newValue = value.toLowerCase().replace(/[^a-z0-9_]/g, '_');

        if (value !== newValue) {
            input.value = newValue;
            $("#templatename").val(newValue);
        }
    }
</script>


<script>
    document.getElementById("bold_txt").addEventListener("click", function () {
        wrapSelectedText("**");
    });

    document.getElementById("italic_txt").addEventListener("click", function () {
        wrapSelectedText("_");
    });

    document.getElementById("Strikethrough_txt").addEventListener("click", function () {
        wrapSelectedText("~~");
    });

    function wrapSelectedText(wrapper) {
        var textarea = document.getElementById("msg");
        var start = textarea.selectionStart;
        var end = textarea.selectionEnd;

        if (start === end) {
            return;
        }

        var selectedText = textarea.value.substring(start, end);
        var beforeText = textarea.value.substring(0, start);
        var afterText = textarea.value.substring(end);


        var newText = beforeText + wrapper + selectedText + wrapper + afterText;

        textarea.value = newText;
        textarea.setSelectionRange(start, end + wrapper.length * 2);

        $('#pre_msg').html(formatMessage(newText));
    }
</script>

