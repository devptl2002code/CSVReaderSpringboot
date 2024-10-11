function updateLiveTime() {
    var currentTime = new Date();
    var hours = currentTime.getHours();
    var minutes = currentTime.getMinutes();
    var ampm = hours >= 12 ? 'PM' : 'AM';

    // Convert 24-hour time to 12-hour time
    hours = hours % 12;
    hours = hours ? hours : 12; // The hour '0' should be '12' in AM/PM

    // Ensure two-digit formatting
    hours = (hours < 10) ? "0" + hours : hours;
    minutes = (minutes < 10) ? "0" + minutes : minutes;

    var formattedTime = hours + ":" + minutes + " " + ampm;
    document.getElementById("liveTime").innerHTML = formattedTime;
    document.getElementById("prv_livetime").innerHTML = formattedTime;

}

setInterval(updateLiveTime, 1000);
updateLiveTime();


/* Dynamic message changes for mobile preview */
/*$('#msg').on('input', function () {
    var message = $(this).val();
    $('#pre_msg').text(message);
});*/

$('#msg').on('input', function () {
    var message = $(this).val();
    $('#pre_msg').html(formatMessage(message));
});


/*
function formatMessage(message) {
    message = message
        .replace(/\*\*(.*?)\*\*!/g, '<b>$1</b>') // Bold
        .replace(/_(.*?)_/g, '<i>$1</i>') // Italic
        .replace(/~~(.*?)~~/g, '<del>$1</del>'); // Strikethrough

    return message;
}
*/


// create new line when user put enter
$('#msg').on('keydown', function (e) {
    if (e.key === 'Enter') {
        // Prevent default action (new line) if needed
        e.preventDefault();

        // Insert \n in the textarea
        var start = this.selectionStart;
        var end = this.selectionEnd;

        // Update the textarea value with \n
        var newText = $(this).val().substring(0, start) + "\n" + $(this).val().substring(end);
        $(this).val(newText);

        // Set the new cursor position
        this.setSelectionRange(start + 1, start + 1);

        // Update the preview
        $('#pre_msg').html(formatMessage(newText));
    }
});

function formatMessage(message) {
    // Replace markdown-like syntax with HTML tags
    message = message
        .replace(/\*\*(.*?)\*\*/g, '<b>$1</b>') // Bold
        .replace(/_(.*?)_/g, '<i>$1</i>') // Italic
        .replace(/~~(.*?)~~/g, '<del>$1</del>'); // Strikethrough

    // Replace newlines with <br> for HTML formatting
    message = message.replace(/\n/g, '<br>');

    return message;
}


$('#footer').on('input', function () {
    var message = $(this).val();
    $('#pre_footer').text(message);
});


$('#pre_cbtncap').text('Call Now');

$('#cbtncap').on('input', function () {
    var message = $(this).val();
    $('#pre_cbtncap').text(message);
});

$('#callno').on('input', function () {
    var message = $(this).val();
    $('#pre_callno').text(message);
});


$('#pre_lcap').text('Visit Now');

$('#lcap').on('input', function () {
    var message = $(this).val();
    $('#pre_lcap').text(message);
});

$('#link').on('input', function () {
    var message = $(this).val();
    $('#pre_link').text(message);
});

$('#templatename').on('input', function () {
    var message = $(this).val();
    $('#pre_tempname').text("of [" + message + "]");
});
