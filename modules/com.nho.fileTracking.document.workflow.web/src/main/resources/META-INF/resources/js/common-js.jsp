<portlet:resourceURL var="assigneTaskForWorkflowURL" id="/assign/Task/URL"></portlet:resourceURL>
<portlet:resourceURL var="fetchAssignedFilesURL" id="fetch/assigned/files"></portlet:resourceURL>
<portlet:resourceURL var="updateDocumentStatusUrl" id="update/document/status"></portlet:resourceURL>
<portlet:resourceURL var="populateUsersUrl" id="populate/user/url"></portlet:resourceURL>
<portlet:resourceURL var="reuploadDocumentFileUrl" id="reupload/document/url"></portlet:resourceURL>
<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<%if(friendlyURL=="document-workflow") {%>
<script>

function handleUpload(event){
	event.preventDefault();
    const fileInputId = "document-file";
    const docName = document.getElementById("document-name").value.trim();
    const docDesc = document.getElementById("document-description").value.trim();
    uploadDocuments(fileInputId,docName,docDesc);
    return false; 
}
  
//upload a document
async function uploadDocuments(inputId,docName,docDesc) {
	  const input = document.getElementById(inputId);
	  const file = input.files[0];

	  console.log("Selected file:", file);

	  if (!file) {
	    alert("Please choose a file to upload.");
	    return;
	  }
	
	  const folderName = "NHO Documents";
	  
	  const groupId = Liferay.ThemeDisplay.getScopeGroupId();
	  console.log("Group ID:", groupId);

	  // Step 1: Get Folder ID by folder name
	  const folderId = await getFolderIdByName(groupId, folderName);
	  console.log("Folder ID for", folderName + ":", folderId);

	  if (folderId === null) {
	   Liferay.Util.openToast({message: "Upload failed! Target folder not found. Please try again or contact support.", type: 'danger'});
	    return;
	  }
	  const safeFileName = generateSafeFileName(file);
	  const { finalName, baseName } = generateSafeFileName(file);
	  const renamedFile = new File([file], finalName, { type: file.type });
	  
	  const metadata = {
		        title: docName,  
		        description: docDesc,
		    };

	  // Step 2: Prepare FormData
	  const formData = new FormData();
	  formData.append("file", renamedFile);
	  formData.append("document", JSON.stringify(metadata));

	  console.log(" FormData ready to be uploaded");

	  // Step 3: Upload via REST API
	  try {
		const url = "/o/headless-delivery/v1.0/document-folders/" + folderId + "/documents";
	    const response = await fetch(url, {
	    	
	      method: "POST",
	      body: formData,
	      headers: {
              "Accept": "application/json",
              "x-csrf-token": Liferay.authToken  // <-- use authToken
          },
          credentials: "include" // important: send cookies/session

	    });

	    console.log("Response status:", response.status);

	    if (response.ok) {
	      const result = await response.json();
	      console.log("Upload Success:", result);
	      assigneTaskForWorkflow(result.id,result.creator.id,"Upload");
	  	  Liferay.Util.openToast({message: "Document has been uploaded successfully.", type: 'success'});	
	  	  input.value = "";
	  	  $("#document-name").val("");
	  	  $("#document-description").val("");
	    } else {
	      const errorText = await response.text();
	      try {
	    	  const errorObj = JSON.parse(errorText);
	    	  console.error("Upload failed:", errorObj);
	    	  Liferay.Util.openToast({message: 'Upload failed! ' + errorObj.title, type: 'danger'});
	    	} catch (e) {
	    	  console.error("Upload failed:", errorText);
	    	  Liferay.Util.openToast({message: "Upload failed. Please try again.", type: 'danger'});
	    	}
	    }
	  } catch (error) {
	    console.error("Error during upload:", error);
	    Liferay.Util.openToast({message: "Unexpected error occurred during file upload.", type: 'danger'});
	  }
	}

	//getting a folder name
async function getFolderIdByName(groupId, folderName) {
	  console.log("Fetching folder ID for:", folderName);
	  const url1 = "/o/headless-delivery/v1.0/sites/" + groupId + "/document-folders";
	  const response = await fetch(url1,
	    {
		  headers: {
              "Accept": "application/json",
              "x-csrf-token": Liferay.authToken  // <-- use authToken
          },
          credentials: "include" // important: send cookies/session
	    }
	  );

	  const data = await response.json();
	  console.log("Folder List Response:", data);

	  const folder = data.items.find((f) => f.name === folderName);
	  return folder ? folder.id : null;
	}
   
</script>

<%}else if(friendlyURL=="document-admin"){%>

<script>

var deleteRowReference = null;
var deleteId = null;
var rejectFileEntryId=null;

var approveRowReference = null;
var approveId = null;
var approveFileEntryId = null;

var assignRowReference = null;
var assignId = null;
var assignFileEntryId=null;

var reuploadRowReference = null;
var reuploadId = null;
var reuploadFileEntryId=null;
var reuploadDocumentName=null;
var reuploadDocumentDescription=null;


/* $(document).on("click", ".hidePopup", function () {
    $("#approveModal").modal("hide");
    $("#deleteModal").modal("hide");
    $("#assignModal").modal("hide");
});
 */
 
var table;

$(document).ready(function () {
    // Initialize DataTable once
    table = $('#dataTable').DataTable({
        columnDefs: [
            { targets: [0], orderData: [0, 1] },
            { targets: [1], orderData: [1, 0] },
            { targets: [4], orderData: [4, 0] }
        ],
        pageLength: 10,          // Show all rows or set to default
        lengthChange: true,
        scrollY: '400px',
        scrollCollapse: true
    });

    // Hide first layout row if needed
    $(".data-table-box").find(".dt-layout-row").first().addClass("hide");

    // Fetch and populate assigned files
    fetchAssignedFiles(); 
});

function fetchAssignedFiles() {
    $.ajax({
        type: "GET",
        url: "${fetchAssignedFilesURL}",
        data: {},
        success: function (data) {
            try {
                // Remove JSON.parse
                var parsedData = data; // data is already an object/array
                console.log(parsedData);

                table.clear(); // Clear previous entries

                $.each(parsedData, function (index, task) {
                    var sNo = task.sNo || index + 1;
                    var taskId = task.taskId || "-";
                    var createdDate = task.createdDate || "-";
                    var documentName = task.documentName || "Not Available";
                    var uploadedBy = task.uploadedBy || "Not Available";
                    var assignedBy = task.assignedBy || "Not Available";
                    var department = task.department || "Not Available";
                    var roles = task.roles || "Not Available";
                    var status = task.status || "Pending";

                    // Status badges with background colors
                    var statusBadge = '';
                    if (status === "Pending") {
                        statusBadge = '<span class="badge badge-warning" style="background-color: #fff3cd; color: #856404; border: 1px solid #ffeaa7;">Pending</span>';
                    } else if (status === "Approved") {
                        statusBadge = '<span class="badge badge-success" style="background-color: #d1f2eb; color: #0d6256; border: 1px solid #a3e4d7;">Approved</span>';
                    } else if (status === "Rejected") {
                        statusBadge = '<span class="badge badge-danger" style="background-color: #fadbd8; color: #78281f; border: 1px solid #f5b7b1;">Rejected</span>';
                    } else {
                        statusBadge = '<span class="badge badge-secondary">' + status + '</span>';
                    }

                    var historyBtn = '<button class="btn btn-info btn-sm history-btn" onclick=\'showHistory(' + JSON.stringify(task.history) + ')\'> ' +
    					'<i class="fas fa-history"></i> History' + '</button>';

                    var preview = '<a href="' + task.previewUrl + '" target="_blank" style="color: inherit; text-decoration: none;"><i class="fas fa-eye"></i> Preview</a>';

                    var actions = '';
                    var rowClass = ''; // For greyed-out rows

                    if (status === "Pending") {
                        actions = 
                        	'<div class="dt-actions">' +
                            '<button class="dt-action-btn approve" title="Approve" onclick="approveRow(this,' + task.taskId + ',' + task.fileEntryId + ')">' +
                                '<i class="fas fa-check"></i>' +
                            '</button>' +
                            '<button class="dt-action-btn reject" title="Reject" onclick="deleteRow(this,' + task.taskId + ',' + task.fileEntryId + ')">' +
                                '<i class="fas fa-times"></i>' +
                            '</button>' +
                            '<button class="dt-action-btn assign" title="Assign To" onclick="assignRow(this,' + task.taskId + ',' + task.fileEntryId + ')">' +
                                '<i class="fas fa-share-alt"></i>' +
                            '</button>' +
                        '</div>';

                    }else if (status === "Rejected") {
                        actions = 
                        	'<div class="dt-actions">' +
                            '<button class="dt-action-btn reupload" title="Re-upload" ' +
                            'onclick="openReuploadDialog(this,' +
                                task.taskId + ',' +
                                task.fileEntryId + ',\'' +
                                task.documentName.replace(/'/g, "\\'") + '\',\'' +
                                task.documentDescription.replace(/'/g, "\\'") +
                            '\')">' +
                                '<i class="fas fa-upload"></i> Re-upload' +
                            '</button>' +
                        '</div>';
                    } else if (status === "Approved") {
                        actions = '<span class="badge badge-success" style="background-color: #d1f2eb; color: #0d6256; border: 1px solid #a3e4d7;">Completed</span>';
                        rowClass = 'approved-row';
                    }

                    var rowNode =  table.row.add([
                        sNo,
                        taskId,
                        createdDate,
                        documentName,
                        uploadedBy,
                        assignedBy,
                        department,
                        roles,
                        statusBadge,
                        historyBtn,
                        preview,
                        actions
                        ]).draw(false).node();

                    if (rowClass) {
                        $(rowNode).addClass(rowClass);
                    }
                });

            } catch (e) {
                console.error("Failed to process assigned tasks", e);
            }
        },
        error: function(xhr, status, error) {
            console.error("Failed to fetch assigned tasks", error);
        }
    });
}


function deleteRow(button, id, fileEntryId) {
    deleteId = id;
    rejectFileEntryId = fileEntryId;
    deleteRowReference = $(button).closest("tr");
    $('#deleteModal').modal('show');
}
function approveRow(button, id,fileEntryId) {
	approveId = id;
	approveFileEntryId = fileEntryId;
	approveRowReference = $(button).closest("tr");
    $('#approveModal').modal('show');
}
function assignRow(button, id,fileEntryId) {
	assignId = id;
	assignFileEntryId = fileEntryId;
	assignRowReference = $(button).closest("tr");
    $('#assignModal').modal('show');
}
function openReuploadDialog(button, id,fileEntryId,documentName, documentDescription) {
	reuploadId = id;
	reuploadFileEntryId = fileEntryId;
	reuploadRowReference = $(button).closest("tr");
	reuploadDocumentName = documentName;
	reuploadDocumentDescription = documentDescription;
    $('#reuploadModal').modal('show');
}


$(document).on("click", "#confirmDeleteButton", function () {
	let comment=$("#rejectionComment").val();
    if (deleteId === null || deleteRowReference === null || rejectFileEntryId === null) return;
    updateDocumentStatus(rejectFileEntryId,deleteId,"reject","",comment);
});
$(document).on("click", "#confirmApproveButton", function () {
    if (approveId === null || approveRowReference === null || approveFileEntryId === null) return;
    updateDocumentStatus(approveFileEntryId,approveId,"approve");
});
$(document).on("click", "#confirmAssignButton", function () {
	let userId=$("#assignUserDropdown").val();
	let comment=$("#assignComment").val();
    if (assignId === null || assignRowReference === null || userId === null || assignFileEntryId === null)return;
    updateDocumentStatus(assignFileEntryId,assignId,"assign",userId,comment);
});
$(document).on("click", "#confirmReuploadButton", async function () {
	 var inputId="reuploadFile";
	 const input = document.getElementById(inputId);
	 const file = input.files[0];
    if (reuploadId === null || reuploadRowReference === null || reuploadDocumentName === null || reuploadFileEntryId === null || reuploadDocumentDescription === null || file === null)return;
    await reuploadDocumentFile(file, reuploadId, reuploadFileEntryId,reuploadDocumentName,reuploadDocumentDescription);
});

	
	
	function updateDocumentStatus(fileEntryId,taskId, action,assignUserId,comment) {
    $.ajax({
        type: "POST",
        url: "${updateDocumentStatusUrl}",
        data: {
            "<portlet:namespace/>taskId": taskId,
            "<portlet:namespace/>action": action,
            "<portlet:namespace/>fileEntryId": fileEntryId,
            "<portlet:namespace/>assignUserId": assignUserId,
            "<portlet:namespace/>comment": comment
        },
        success: function(response) {
        	 try {
                 // If response is string, parse it
                 if (typeof response === "string") {
                     response = JSON.parse(response);
                 }

                 if (response.status === "success") {
                	 Liferay.Util.openToast({message: response.message, type: 'success'});
                	 location.reload(); // Refresh table
                 } else {
                	 Liferay.Util.openToast({message: "Error occured while updating document status", type: 'danger'});
                 }
             } catch (e) {
             }
        },
        error: function() {
        }
    });
}
	
 $(document).on("change", "#departmentDropdown", function() {
        var orgId = $(this).val();
        populateUsers(orgId); 
    });

 function populateUsers(orgId) {
	  var $userDropdown = $("#assignUserDropdown"); // define here
	  $userDropdown.empty().append('<option value="">-- Select User --</option>');
		 $.ajax({
		     type: "POST",
		     url: "${populateUsersUrl}",
		     data: {
		         "<portlet:namespace/>orgId": orgId,
		     },
		     success: function(users) {
		     	  if (typeof users === "string") {
		                users = JSON.parse(users);
		            }

		            $.each(users, function(i, user) {
		                $userDropdown.append(
		                    $('<option>', { value: user.userId, text: user.fullName })
		                );
		            });
		     },
		     error: function() {
		     }
		 });
		}
 

 async function reuploadDocumentFile(file, taskId, fileEntryId,documentName,description) {
	    if (!file) {
	        alert("Please choose a file to re-upload.");
	        return;
	    }
	    console.log("Selected file for re-upload:", file);
	    // Generate safe file names
	    const { finalName, baseName } = generateSafeFileName(file);
	    const renamedFile = new File([file], finalName, { type: file.type });

	    console.log("Renamed file:", renamedFile.name);

	    // Optional metadata
	    const metadata = {
	        title: documentName,  // use safe file name as title
	        fileName: finalName, 
	        description: description,
	    };

	    // Prepare FormData
	    const formData = new FormData();
	    formData.append("file", renamedFile);
	    formData.append("document", JSON.stringify(metadata));

	    console.log("FormData ready for re-upload");

	    // PUT API endpoint with concatenation
	    const url = "/o/headless-delivery/v1.0/documents/" + fileEntryId;

	    try {
	        const response = await fetch(url, {
	            method: "PUT",
	            body: formData,
	            headers: {
	                "x-csrf-token": Liferay.authToken,
	                "Accept": "application/json"
	            },
	            credentials: "include"
	        });

	        console.log("Response status:", response.status);

	        if (response.ok) {
	            const result = await response.json();
	            console.log("Document re-uploaded successfully:", result);
	            Liferay.Util.openToast({ message: "Document has been re-uploaded successfully.", type: "success" });
	            assigneTaskForWorkflow(result.id,result.creator.id,"ReUpload");
	        } else {
	            const errorText = await response.text();
	            try {
	                const errorObj = JSON.parse(errorText);
	                console.error("Re-upload failed:", errorObj);
	                Liferay.Util.openToast({ message: "Re-upload failed! " + errorObj.title, type: "danger" });
	            } catch (e) {
	                console.error("Re-upload failed:", errorText);
	                Liferay.Util.openToast({ message: "Re-upload failed. Please try again.", type: "danger" });
	            }
	        }
	    } catch (error) {
	        console.error("Error during re-upload:", error);
	        Liferay.Util.openToast({ message: "Unexpected error occurred during file re-upload.", type: "danger" });
	    }
	}
 function showHistory(history) {
	    var taskInfoBody = $('#taskInfoBody');
	    var logsTbody = $('#logsTable tbody');

	    taskInfoBody.empty();
	    logsTbody.empty();

	    history.forEach(function(task) {
	        // Task Info ek hi row
	        var taskRow = '<tr>' +
	            '<td>' + (task.taskId || '-') + '</td>' +
	            '<td>' + (task.performedByName || task.performedBy || '-') + '</td>' +
	            '<td>' + (task.completedOn ? new Date(task.completedOn).toLocaleString() : 'Not Available') + '</td>' +
	            '</tr>';
	        taskInfoBody.append(taskRow);

	        // Logs rows
	        task.logs.sort((a, b) => new Date(a.createDate) - new Date(b.createDate));
	        task.logs.forEach(function(log) {
	            var dateStr = log.createDate ? new Date(log.createDate).toLocaleString() : '-';
	            var action = log.sentence || '-';
	            var prevAssignee = log.previousAssigneeName || '-';
	            var newAssignee = log.targetAssigneeName || '-';
	            var comment = log.comment || '-';

	            var logRow = '<tr>' +
	                '<td>' + dateStr + '</td>' +
	                '<td>' + action + '</td>' +
	                '<td>' + prevAssignee + '</td>' +
	                '<td>' + newAssignee + '</td>' +
	                '<td>' + comment + '</td>' +
	                '</tr>';

	            logsTbody.append(logRow);
	        });
	    });

	    $('#historyModal').modal('show');
	}

</script>


<%} %>

<script>

//for assigning a task

function assigneTaskForWorkflow(fileEntryId, userId,comment){
	    $.ajax({
	        type: "POST",
	        url: "${assigneTaskForWorkflowURL}",
	        data: {
	            "<portlet:namespace/>fileEntryId": fileEntryId,
	            "<portlet:namespace/>userId": userId,
	            "<portlet:namespace/>comment": comment
	        },
	        success: function(response) {
	        	location.reload();
	        },
	        error: function(xhr) {
	        }
	    });
	}
	
//for avoiding too long error and same name in file name
function generateSafeFileName(file) {
	  const base36 = Date.now().toString(36);
	  const randDigit = Math.floor(Math.random() * 10);
	  const suffix = base36 + randDigit;

	  const extension = file.name.split('.').pop() || 'pdf';
	  let baseName = file.name.replace(/\.[^/.]+$/, "").replace(/[\\/:*?"<>|]/g, "_");

	  if (baseName.length > 20) {
	    baseName = baseName.substring(0, 20);
	  }

	  const finalName = baseName + "_" + suffix + "." + extension;
	  return { finalName, baseName };
	}



</script>

