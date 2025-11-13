<portlet:resourceURL var="getDashboardDataUrl" id="get/dashboard/data"></portlet:resourceURL>
<script>

$(document).ready(function () {
	getDashboardData();
});

function getDashboardData(){
	debugger;
	$.ajax({
		type: "POST",
		url: "${getDashboardDataUrl}",
		data: {
		},
		success: function (result) {
			debugger;
			let data = (typeof result === "string") ? JSON.parse(result) : result;
            $("#totalActive").text(data.totalCreatedByCodeFiles || 0);   
            $("#pendingFilesCount").text(data.totalPendingFiles || 0);   
            $("#totalDoc").text(data.totalDocuments || 0);               
            $("#superText").text(data.highPriorityCount || 0);               
            $("#criticalText").text(data.mediumPriorityCount || 0);               
            $("#normalText").text(data.lowPriorityCount || 0);               
            $("#approvedCount").text(data.totalApprovedFiles || 0);      
            $("#rejectedCount").text(data.totalRejectFiles || 0);     
            $("#returnForCorrectionRejectedDocs").text(data.returnForCorrectionRejectedDocs || 0);     
            $("#nhoUserCount").text(data.nhoUserCount || 0);     
            
            let latest = data.latestFileActivity;

			if (latest && !latest.message) {
				$(".info-time").text(latest.createdDate);
				$(".info-username").text(latest.createdBy || "N/A");
				$(".recent-file-activity-para").text(latest.folderName || "N/A");
				$(".recent-file-activity-info-content").first().text("-"); 
				$(".recent-file-activity-info-content").last().text(latest.status || "N/A");
			} else {
				$(".recent-file-activity").html(`
					<div class="p-3 text-center">
						<p class="text-muted mb-0">No recent file activity found.</p>
					</div>
				`);
			}
            updateCaseChart();
       },
		error: function () {
			console.error("Error fetching dashboard data");
		}
	});
}

function updateCaseChart() {
    debugger;
    var totalActive = parseInt(document.getElementById("totalActive").innerText) || 0;
    var superCount = parseInt(document.getElementById("superText").innerText) || 0;
    var criticalCount = parseInt(document.getElementById("criticalText").innerText) || 0;
    var normalCount = parseInt(document.getElementById("normalText").innerText) || 0;

    var totalFilled = superCount + criticalCount + normalCount;
    var remaining = Math.max(totalActive - totalFilled, 0);

    var superWidth = (superCount / totalActive) * 100;
    var criticalWidth = (criticalCount / totalActive) * 100;
    var normalWidth = (normalCount / totalActive) * 100;

    document.querySelector(".bar.super").style.width = superWidth + "%";
    document.querySelector(".bar.critical").style.width = criticalWidth + "%";
    document.querySelector(".bar.normal").style.width = normalWidth + "%";
   // this is for future use if summary present
    var summaryText = 
        "Super: " + superCount + 
        " | Critical: " + criticalCount + 
        " | Normal: " + normalCount + 
        " | Total Active: " + totalActive + 
        " | Remaining: " + remaining;

    var summaryElem = document.getElementById("summaryText");
    if (summaryElem) {
        summaryElem.innerText = summaryText;
    }

    console.log("Chart Updated  " + summaryText);
}

</script>