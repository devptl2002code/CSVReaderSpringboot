var lcap = "";
var link = "";
var cbtncap = "";
var callno = "";

var urltype = "";
var dynamiclink = "";

var footer = "";
var dynamicFieldNames = [];

var flowaction = "";
var flowtext = "";
var flowscreen = "";
var flowid = "";
var flowname = "";
var flowjson = "";

var lang = "en";
var category = null;
$("#lang").select2({theme: SELECT2_THEME});
$("#category").select2({theme: SELECT2_THEME});
$("#actionbtns").select2({theme: SELECT2_THEME});
$("#flow_action").select2({theme: SELECT2_THEME});
$("#flow_type").select2({theme: SELECT2_THEME});

var umedia = "";
var mediaPond;

$.fn.filepond.registerPlugin(
    FilePondPluginImagePreview,
    FilePondPluginFileValidateType,
    FilePondPluginFileValidateSize
);

mediaPond = FilePond.create(document.getElementById("mediaFileInput"), {
    maxFiles: 1,
    maxFileSize: '5120KB',
    allowPaste: false,
    labelIdle: 'Drag & Drop media file or <span class="filepond--label-action">Browse</span>',
    server: {
        url: '../wapp/upload/media',
        process: {
            onload: function (fd) {
                umedia = fd;
            },
        },
    },
    onprocessfile: function (error, file) {
        if (error) {
            console.error('File upload error:', error);
        } else {

            document.getElementById("div_prv_atts").innerHTML = getAttachmentsHtml([umedia]);
        }
    },
    onremovefile: function () {
        resetPrvAtts();
    },
    acceptedFileTypes: ['image/png', 'image/jpeg', 'video/mp4', 'video/3GP', 'video/3gp', 'application/pdf'],
});


function resetPrvAtts() {
    document.getElementById('div_prv_atts').innerHTML = '';
}


function getAttachmentsHtml(attachments) {
    if (!attachments || attachments.length === 0) {
        return '';
    }

    let attachmentsHtml = '<div class="attachments-wrapper">';
    attachments.forEach(attachment => {
        const isImage = isImageAttachment(attachment);
        const isVideo = isVideoAttachment(attachment);
        const isPDF = isPDFAttachment(attachment);
        var leafname = (attachment).split('\\').pop().split('/').pop();

        if (isImage) {
            attachmentsHtml += `
                <span class="attachment-badge p-1 m-1">
                    <img src="../${attachment}" height="180" class="attachment-preview" data-toggle="modal" data-target="#attachmentModal" data-attachment="../${attachment}" />
                </span>`;
        } else if (isVideo) {
            attachmentsHtml += `
                <video width="320" height="240" controls>
                    <source src="../${attachment}" type="video/mp4">
                    Your browser does not support the video tag.
                </video>`;
        } else if (isPDF) {
            attachmentsHtml += `
                 <span class="attachment-badge p-2 m-1">
                    <img src="../../img/mobile/pdf.png" height="120" class="attachment-preview" data-toggle="modal" data-target="#attachmentModal" />
                </span>`;
        } else {
            attachmentsHtml += `
                <a href="../${attachment}" target="_blank" title="${leafname}" class="file-link">
                    <svg xmlns="http://www.w3.org/2000/svg" width="100" height="100" fill="currentColor" class="bi bi-file-earmark-fill mb-2" viewBox="0 0 16 16" style="position: relative; z-index: 1;">
                        <path d="M4 0h5.293A1 1 0 0 1 10 .293L13.707 4a1 1 0 0 1 .293.707V14a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V2a2 2 0 0 1 2-2m5.5 1.5v2a1 1 0 0 0 1 1h2z"/>
                    </svg>
                    <div class="file-info">
                        ${leafname}
                    </div>
                </a>`;
        }
    });
    attachmentsHtml += '</div>';

    return attachmentsHtml;
}

function isImageAttachment(attachment) {
    const imageExtensions = ['.png', '.jpg', '.jpeg', '.gif', '.bmp', '.svg'];
    const lowerCaseAttachment = attachment.toLowerCase();
    return imageExtensions.some(extension => lowerCaseAttachment.endsWith(extension));
}

function isVideoAttachment(attachment) {
    const videoExtensions = ['.mp4', '.3gp'];
    const lowerCaseAttachment = attachment.toLowerCase();
    return videoExtensions.some(extension => lowerCaseAttachment.endsWith(extension));
}

function isPDFAttachment(attachment) {
    const pdfExtension = '.pdf';
    const lowerCaseAttachment = attachment.toLowerCase();
    return lowerCaseAttachment.endsWith(pdfExtension);
}


function saveTemplate() {

    var dynamicFieldValues = [];
    var allDynamicFieldsFilled = true;

    $('#dynamicFields input[type="text"]').each(function () {
        var fieldValue = $(this).val().trim();
        dynamicFieldValues.push(fieldValue);

        if (fieldValue === '') {
            allDynamicFieldsFilled = false;
            $(this).addClass('is-invalid');
        } else {
            $(this).removeClass('is-invalid');
        }
    });

    var dvariables = dynamicFieldValues.join(',');

    var qreplytextsValues = [];
    var allqreplytextsFilled = true;

    $('#div_addnewbtn input[type="text"]').each(function () {
        var fieldValue = $(this).val().trim();
        qreplytextsValues.push(fieldValue);

        if (fieldValue === '') {
            allqreplytextsFilled = false;
            $(this).addClass('is-invalid');
        } else {
            $(this).removeClass('is-invalid');
        }
    });

    var qreply = qreplytextsValues.join(',');


    lcap = $("#lcap").val();
    link = $("#link").val();
    urltype = $("#urltype").val();
    dynamiclink = $("#dynamicurl").val();
    cbtncap = $("#cbtncap").val();
    callno = $("#callno").val();
    lang = $("#lang").val();
    category = $("#category").val();
    footer = $("#footer").val();

    /* Flow */
    flowtext = $("#flow_text").val();
    flowscreen = $("#navigate_screen").val();
    flowid = $("#flow_id").val();
    flowname = $("#flow_name").val();
    flowjson = $("#flow_json").val().toString();

    var flowtypetext = "";
    if ($("#flow_type").val() !== "none" && $("#flow_type").val() === "type_flow_id") {
        flowtypetext = flowtext;
    } else if ($("#flow_type").val() !== "none" && $("#flow_type").val() === "type_flow_name") {
        flowtypetext = flowname;
    }
    if ($("#flow_type").val() !== "none" && $("#flow_type").val() === "type_flow_json") {
        flowtypetext = flowjson;
    }

    var flowtype = "";
    if ($("#flow_type").val() !== "none") {
        flowtype = $("#flow_type").val();
    }

    var btntype = "";
    if ($("#actionbtns").val() !== "None") {
        btntype = $("#actionbtns").val().toString();
    }


    var btn3cap = $("#btn3cap").val();
    var btn3numb = $("#btn3numb").val();
    var btn3msg = $("#btn3msg").val();

    if (btn3cap === "") {
        btn3cap = "Whatsapp Now";
    }
    if (lcap === "") {
        lcap = "Visit now";
    }
    if (cbtncap === "") {
        cbtncap = "Call Now";
    }
    if (link.length !== 0 && !isValidURL(link)) {
        document.getElementById("link").focus();
        errorswal("Opps...", "Invalid Link. List Must start with http or https")
        return;
    }

    var finalmsg = $('#msg').val().trim();

    if (finalmsg.slice(-2) === '}}') {
        Swal.fire('The message won\'t end with a variable', '', 'error');
    } else if ($("#templatename").val() === "") {
        Swal.fire('Please enter the template name.', '', 'error');
    } else if ($("#msg").val().length > 1024) {
        Swal.fire('You have entered ' + $("#msg").val().length + ' characters. Please enter less than 1024 characters.');
    } else if ($("#footer").val().length > 60) {
        Swal.fire('You have entered ' + $("#footer").val().length + ' characters. Please enter less than 60 characters.');
    } else if (category === "") {
        Swal.fire('Please select the category first.', '', 'error');
    } else if (!areDynamicFieldsInSequence(dynamicFieldNames)) {
        Swal.fire({
            title: "You inserted variables in the wrong order. Fix it.",
            icon: "warning"
        });
    } else if (!allDynamicFieldsFilled) {
        Swal.fire({
            title: "Please fill out all of the variable fields.",
            icon: "warning"
        });
    } else if (!allqreplytextsFilled) {
        Swal.fire({
            title: "Please fill out all of the add buttons fields.",
            icon: "warning"
        });
    } else {
        $.ajax({
            method: "POST",
            url: "../wapp/officalwatemplate/save",
            data: {
                "templatename": $("#templatename").val(),
                "msg": $("#msg").val(),
                "media": umedia,
                "lang": lang,
                "category": category,
                "lcap": lcap,
                "lnk": link,
                "urltype": urltype,
                "lnkexm": dynamiclink,
                "cbtncap": cbtncap,
                "callno": callno,
                "btn3cap": btn3cap,
                "btn3numb": btn3numb,
                "btn3msg": btn3msg,
                "footer": footer,
                "dvariables": dvariables,
                "qreply": qreply,
                "isbtn": true,
                "btntype": btntype,
                "flow_text": flowtext,
                "navigate_screen": $("#navigate_screen").val(),
                "flow_action": $("#flow_action").val(),
                "flowtype": flowtype,
                "flowtype_text": flowtypetext, // contain val from flow-id/text/json
            },
            beforeSend: function (c) {
                $("#btnsndnow").prop("disabled", true).html('<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> Sending...');
            },
        }).done(function (resp) {
            $("#btnsndnow").prop("disabled", false).html('Save Template');
            Swal.fire(resp.msg, '', resp.icn).then(function () {
                resetAllWaTemplate();
            });
        });


    }
}

function areDynamicFieldsInSequence(dynamicFieldNames) {
    var expectedNumber = 1;

    for (var i = 0; i < dynamicFieldNames.length; i++) {
        var currentNumber = parseInt(dynamicFieldNames[i]);

        if (isNaN(currentNumber) || currentNumber !== expectedNumber) {
            return false;
        }
        expectedNumber++;
    }
    return true;
}


// Dynamic Variable
$(document).ready(function () {
    $('#msg').on('input', function () {
        handleInput($(this).val());
    });

    $('#btn_addvarriable').on('click', function () {
        var newdvarCount = dynamicFieldNames.length + 1;
        var oldmsg = $('#msg').val();
        $('#msg').val(oldmsg + ' {{' + newdvarCount + '}}').trigger('input');
    });

    // Add event listeners for dynamic variable text boxes
    $('#dynamicFields').on('input', 'input', function () {
        updateMessage();
    });
});

function createDynamicField(variableName) {
    var dynamicField = $('<div>').html(
        '<span><small style="color:red;">(Max 200 Characters)</small>' +
        '<input type="text" class="form-control m-2" id="' + variableName + '" name="' + variableName + '" placeholder="Enter content for {{' + variableName + '}}" maxlength="200">'
        + '</span>'
    );

    $('#dynamicFields').append(dynamicField);
}

function handleInput(value) {
    // Regular expression to find variables inside {{}}
    var regex = /\{\{([^}]+)\}\}/g;
    var matches = value.match(regex);

    $('#dynamicFields').empty();
    dynamicFieldNames = [];

    if (matches) {
        var expectedNumber = 1;

        matches.forEach(function (match) {
            var variableName = match.replace('{{', '').replace('}}', '');

            dynamicFieldNames.push(variableName);
            dynamicFieldNames.join(',');

            if (!/^\d+$/.test(variableName)) {
                return;
            }
            if (parseInt(variableName) !== expectedNumber) {
                return;
            }

            createDynamicField(variableName);
            expectedNumber++;
        });

        updateMessage();
    }
}

function updateMessage() {
    var message = $('#msg').val();

    dynamicFieldNames.forEach(function (variableName) {
        var variableValue = $('#' + variableName).val();
        var variablePlaceholder = '{{' + variableName + '}}';

        message = message.replace(variablePlaceholder, variableValue || variablePlaceholder);
    });

    // $('#pre_msg').html(message);
    $('#pre_msg').html(formatMessage(message));
}


// Quick Reply Text
var counter = 0;
var maxTextboxes = 3;
var textValues = []; // Array to store text-box values

$("#div_quickreply button").click(function () {
    if (counter < maxTextboxes) {
        counter++;

        var newTextbox = createButton();
        $("#div_addnewbtn").append(newTextbox);

        var newPrvTextbox = createPreview();
        $("#div_prv_addbtns").append(newPrvTextbox);

        if (counter === maxTextboxes) {
            $("#AddButton").prop("disabled", true);
        }
    }
});

function createButton() {
    var index = counter - 1;

    var newTextbox = $("<div>")
        .addClass("input-group mb-2")
        .append(
            $("<input>")
                .attr("type", "text")
                .addClass("form-control")
                .attr("placeholder", "Button Text (Max 25 Characters)")
                .attr("maxlength", 25)
                .on("input", function () {
                    // Update the corresponding value in the array
                    textValues[index] = $(this).val();
                    updatePreviewValues();
                })
        )
        .append(
            $("<button>")
                .addClass("btn btn-danger delete-btn")
                .text("Delete")
                .click(function () {
                    var deleteIndex = $(".delete-btn").index(this);

                    // Remove both text-box
                    $("#div_addnewbtn .input-group").eq(deleteIndex).remove();
                    $("#div_prv_addbtns .input-group").eq(deleteIndex).remove();

                    textValues.splice(deleteIndex, 1);
                    updatePreviewValues();
                    counter--;
                    $("#div_quickreply button").prop("disabled", false);
                })
        );

    return newTextbox;
}


function createPreview() {
    var newPrvTextbox = $("<div>")
        .addClass("input-group mb-2")
        .append(
            $("<input>")
                .attr("type", "text")
                .addClass("form-control")
                .prop("readonly", true)
        );
    return newPrvTextbox;
}

function updatePreviewValues() {
    $("#div_prv_addbtns .form-control").each(function (index) {
        $(this).val(textValues[index] || "");
    });
}

$("#div_flow").hide();
$("#div_calltoaction").hide();
$("#div_quickreply").hide();
$("#div_prv_call").hide();
$("#div_prv_lnk").hide();
$("#div_prv_addbtns").hide();


$("#flow_action").change(function () {
    var selectedValue = $(this).val();
    if (selectedValue === "navigate") {
        $("#div_navigate_screen").show();
    } else if (selectedValue === "data_exchange") {
        $("#div_navigate_screen").hide();
    }
});

/* toggle flow id, text, json input divs with selection */
function hideAllDivs() {
    $("#div_flow_id, #div_flow_name, #div_flow_json").hide();
}

if ($("#flow_type").val() === "none") {
    hideAllDivs();
}
$("#flow_type").change(function () {
    hideAllDivs();
    var selectedValue = $(this).val();
    switch (selectedValue) {
        case "type_flow_id":
            $("#div_flow_id").show();
            break;
        case "type_flow_name":
            $("#div_flow_name").show();
            break;
        case "type_flow_json":
            $("#div_flow_json").show();
            break;
        default:
            hideAllDivs();
            break;
    }
});


$("#actionbtns").change(function () {
    var selectedValue = $(this).val();

    if (selectedValue === "FLOW") {

        updatePreviewValues();

        // Clear values of callno and link
        $("#pre_callno").text('');
        $("#pre_link").text('');
        $('#callno').val('');
        $('#link').val('');

        $("#div_prv_call").hide();
        $("#div_prv_lnk").hide();
        $("#div_prv_addbtns").hide();

        $("#div_calltoaction").hide();
        $("#div_quickreply").hide();
        $("#div_flow").show();

        resetqreply();
    } else if (selectedValue === "CallToAction") {
        // Clear all input fields and text values
        $("#div_prv_addbtns .input-group").remove();
        textValues = [];
        updatePreviewValues();

        $("#div_prv_call").show();
        $("#div_prv_lnk").show();
        $("#div_prv_addbtns").hide();

        $("#div_flow").hide();
        $("#div_calltoaction").show();
        $("#div_quickreply").hide();

        resetqreply();
    } else if (selectedValue === "QuickReply") {

        // Clear values of pre_callno and pre_link
        $("#pre_callno").text('');
        $("#pre_link").text('');
        $('#callno').val('');
        $('#link').val('');

        $("#div_prv_addbtns").show();
        $("#div_prv_call").hide();
        $("#div_prv_lnk").hide();

        $("#div_quickreply").show();
        $("#div_calltoaction").hide();
        $("#div_flow").hide();


    } else {
        // Clear all input fields and text values
        $("#div_prv_addbtns .input-group").remove();
        textValues = [];
        updatePreviewValues();

        // Clear values of callno and link
        $("#pre_callno").text('');
        $("#pre_link").text('');
        $('#callno').val('');
        $('#link').val('');

        $("#div_prv_call").hide();
        $("#div_prv_lnk").hide();
        $("#div_prv_addbtns").hide();

        $("#div_calltoaction").hide();
        $("#div_quickreply").hide();
        $("#div_flow").hide();

        resetqreply();
    }
});


/* Dynamic URL */
$("#div_dynamic_url").hide();
$("#urltype").change(function () {
    var selectedValue = $(this).val();

    if (selectedValue === "dynamic") {
        $("#div_dynamic_url").show();
    } else {
        $("#div_dynamic_url").hide();
    }
});


$('#link').on('input', function () {
    var message = $(this).val();
    var updatedMessage = message + "/";
    $('#span_dynamic_url').text(message);
    $('#dynamicurl').val(updatedMessage);
});


// Reset Fields
function resetqreply() {
    counter = 0;
    qreplytexts = [];
    $("#div_addnewbtn").empty();
    $("#AddButton").prop("disabled", false);
}

function resetAllWaTemplate() {
    document.getElementById("frm_offWaTemp").reset();
    $('#templatename').val('');
    $('#footer').val('');
    $('#div_addnewbtn').val('');
    $("#actionbtns").val('None').trigger('change');
    handleInput('');

    var pond_ids = [];
    if (mediaPond.getFiles().length !== 0) {
        mediaPond.getFiles().forEach(function (file) {
            pond_ids.push(file.id);
        });
    }
    mediaPond.removeFiles(pond_ids);
    umedia = "";

    // reset values of preview fields
    $('#pre_msg').val('');
    $('#pre_footer').val('');
    $('#pre_cbtncap').val('');
    $('#pre_callno').val('');
    $('#pre_lcap').val('');
    $('#pre_link').val('');
    $('#div_prv_addbtns').val('');
}


// Validation
function isValidURL(string) {
    let url;
    try {
        url = new URL(string);
    } catch (_) {
        return false;
    }
    return url.protocol === "http:" || url.protocol === "https:";
}

function isPhone(p) {
    var regex = /^[0-9]{10,13}$/;
    return regex.test(p);
}

function errorswal(a, b) {
    Swal.fire({
        icon: 'error',
        title: a,
        text: b
    })
}