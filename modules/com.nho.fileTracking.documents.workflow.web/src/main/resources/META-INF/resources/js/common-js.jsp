<portlet:resourceURL var="fetchAssignedFilesURL" id="fetch/assigned/files"></portlet:resourceURL>
<portlet:resourceURL var="getOnlyOfficeEditURL" id="get/only/office/edit/url"></portlet:resourceURL>
<portlet:resourceURL var="checkInDocumentURL" id="check/in/doc/url"></portlet:resourceURL>
<portlet:resourceURL var="discardChangesURL" id="discard/changes/url"></portlet:resourceURL>
<portlet:resourceURL var="assigneTaskForWorkflowURL" id="/assign/Task/URL"></portlet:resourceURL>
<portlet:resourceURL var="addFileHistoryUrl" id="add/file/history/url"></portlet:resourceURL>
<portlet:resourceURL var="getFileHistoryUrl" id="get/file/history/url"></portlet:resourceURL>
<portlet:resourceURL var="getRelatedFilesUrl" id="get/related/files"></portlet:resourceURL>
<portlet:resourceURL var="submitFileCommentUrl" id="submit/file/comment/url"></portlet:resourceURL>
<portlet:resourceURL var="getFileCommentUrl" id="get/file/comment/url"></portlet:resourceURL>
<portlet:resourceURL var="updateDocumentStatusUrl" id="update/document/status"></portlet:resourceURL>
<portlet:resourceURL var="getUsersUrl" id="get/user/"></portlet:resourceURL>
<portlet:resourceURL var="getFolderDetailsURL" id="get/folder/details"></portlet:resourceURL>
<portlet:resourceURL var="exportFileUrl" id="export/file"></portlet:resourceURL>
<portlet:resourceURL var="populateUsersUrl" id="populate/user/url"></portlet:resourceURL>
<portlet:resourceURL var="reuploadDocumentFileURL" id="reuplaod/document/url"></portlet:resourceURL>
<script>

var checkInDocumentFileEntryId = null;
var checkInDocumentfilefolderId = null;
var checkInDocumentUploaderUserId = null;

var checkOutDocumentFileEntryId = null;
var checkOutDocumentfilefolderId = null;

var deleteDocRowReference = null;
var deleteDocFileEntryId = null;
var deleteDocfilefolderId = null;
var deleteDocumentName = null;

var returnForCorrectionId = null;
var returnForCorrectionFileEntryId=null;

let nhoUsers = [];

//Fetch All Document Inside File 
function fetchAssignedFiles(folderId) {
    debugger;
    var currentUserId = <%= themeDisplay.getUserId() %>;

    $.ajax({
        type: "GET",
        url: "${fetchAssignedFilesURL}",
        data: {
            "<portlet:namespace/>folderId": folderId
        },
        success: function (data) {
            debugger;
            try {
                var parsedData = data;
                console.log(parsedData);

                var container = document.querySelector("#documents");
                container.innerHTML = "";

                if (!parsedData || parsedData.length === 0) {
                    container.innerHTML =
                        '<div class="no-data text-center p-5">' +
                            '<i class="fas fa-folder-open fa-3x text-muted mb-3"></i>' +
                            '<h5 class="text-muted">No documents found in this File</h5>' +
                            '<p class="text-secondary small">Upload a file or check another File.</p>' +
                        '</div>';
                    return; // stop further execution
                }
                $.each(parsedData, function (index, task) {
                    var documentName = task.documentName || "Untitled";
                    var fileName = task.fileName || "Not Available";
                    var fileSize = task.fileSize || "-";
                    var uploadDate = task.createdDate || "-";
                    var lastModified = task.lastModified || "-";
                    var version = task.version || "1.0";
                    var status = task.status || "Pending";
                    var uploadedBy = task.uploadedBy || "Not Available";
                    var department = task.department || "Not Available";

                    var badgeClass = "bg-secondary";
                    if (status === "Approved") badgeClass = "bg-success";
                    else if (status === "Pending") badgeClass = "bg-warning";
                    else if (status === "Rejected") badgeClass = "bg-danger";
                    
                    var showReturnButton = (task.uploaderUserId != currentUserId && status !== "Rejected");

                    // Start card string
                    var card = '' +
                        '<div class="document-card">' +
                            '<div class="document-card-header">' +
                                '<h5 class="document-card-title">' + documentName + '</h5>' +
                                '<span class="badge ' + badgeClass + '">' + status + '</span>' +
                            '</div>' +
                            '<div class="document-card-body">' +
                                '<div class="document-properties">' +
                                    '<div class="document-property"><span class="property-label">Document Name</span><span class="property-value">' + fileName + '</span></div>' +
                                    '<div class="document-property"><span class="property-label">Document Size</span><span class="property-value">' + fileSize + '</span></div>' +
                                    '<div class="document-property"><span class="property-label">Upload Date</span><span class="property-value">' + uploadDate + '</span></div>' +
                                    '<div class="document-property"><span class="property-label">Uploaded By</span><span class="property-value">' + uploadedBy + '</span></div>' +
                                    '<div class="document-property"><span class="property-label">Department</span><span class="property-value">' + department + '</span></div>' +
                                    '<div class="document-property"><span class="property-label">Last Modified</span><span class="property-value">' + lastModified + '</span></div>' +
                                    '<div class="document-property"><span class="property-label">Version</span><span class="property-value">' + version + '</span></div>' +
                                    '<div class="document-property"><span class="property-label">Status</span><span class="property-value">' + status + '</span></div>' +
                                '</div>' +
                                '<div class="document-actions-full">' +
                                    '<button class="btn btn-preview" onclick="window.open(\'' + task.previewUrl + '\', \'_blank\')">' +
                                        '<i class="fas fa-eye"></i> Preview Document' +
                                    '</button>' +
                                    '<button class="btn btn-history" onclick=\'showHistory(' + JSON.stringify(task.history) + ')\'> ' +
                                        '<i class="fas fa-history"></i> View History' +
                                    '</button>' +
                                    '<button class="btn btn-comment btn-info" onclick="aboutComments(' + task.fileEntryId + ')">' +
                                    '<i class="fas fa-comment"></i> View Comments' +
                                    '</button>';

                    // Add conditional buttons dynamically
                if (task.uploaderUserId == currentUserId) {
				    card +=
				        '<button class="btn btn-outline-primary" onclick="editInOnlyOffice(' + task.fileEntryId + ')">' +
				            '<i class="fas fa-edit"></i> Edit with OnlyOffice' +
				        '</button>' +
				        '<button class="btn btn-delete" onclick="deleteDoc(this, ' + 
				        task.fileEntryId + ', ' + 
				        task.filefolderId + ', \'' + 
				        task.documentName.replace(/'/g, "\\'") + '\')">' +
				            '<i class="fas fa-trash"></i> Delete' +
				        '</button>';

				}
                    
                if (showReturnButton) {
                    card +=
                        '<button class="btn btn-return" onclick="returnForCorrection(' + task.fileEntryId + ', ' + task.taskId + ')">' +
                        '<i class="fas fa-undo"></i> Return for Correction' +
                        '</button>';
                }

				
				card +=
				    '<button class="btn btn-outline-success" onclick="window.open(\'' + task.downloadUrl + '\', \'_blank\')">' +
				        '<i class="fas fa-download"></i> Download' +
				    '</button>';

                    if (status === "Draft") {
                        card +=
                            '<button class="btn btn-outline-success" onclick="checkInDocument(' + task.fileEntryId + ', ' + task.filefolderId + ', ' + task.uploaderUserId + ')">' +
                                '<i class="fas fa-check-circle"></i> Confirm Edit' +
                            '</button>' + 
                            '<button class="btn btn-outline-danger" onclick="checkOutDocument(' + task.fileEntryId + ', ' + task.filefolderId + ')">' +
                            '<i class="fas fa-times-circle"></i> Discard Changes' +
                        '</button>';
                    }
                    if (status === "Rejected" && task.uploaderUserId == currentUserId) {
                        card +=
                            '<button class="btn btn-outline-success" onclick="openReuploadDialog(this,' +
                                task.taskId + ',' + task.fileEntryId + ',\'' +
                                task.documentName.replace(/'/g, "\\'") + '\',\'' +
                                task.documentDescription.replace(/'/g, "\\'") + '\')">' +
                                '<i class="fas fa-check-circle"></i> ReUpload Document' +
                            '</button>';
                    }


                    card +=
                                '</div>' +
                            '</div>' +
                        '</div>';

                    container.insertAdjacentHTML("beforeend", card);
                });

            } catch (e) {
                console.error("Failed to process assigned tasks", e);
            }
        },
        error: function (xhr, status, error) {
            console.error("Failed to fetch assigned tasks", error);
        }
    });
}

//edit with only office
function editInOnlyOffice(fileEntryId) {
	 debugger;
	    $.ajax({
	        url: '${getOnlyOfficeEditURL}', 
	        type: 'GET',
	        data: {
	            "<portlet:namespace/>fileEntryId": fileEntryId
	        },
	        success: function (response) {
	        	debugger;
	            if (response && response.editURL) {
	                // Open OnlyOffice in a new tab or modal
	                window.open(response.editURL, '_blank');
	            } else {
	                alert("Failed to generate OnlyOffice URL.");
	            }
	        },
	        error: function (xhr, status, error) {
	            console.error("Error fetching OnlyOffice edit URL:", error);
	        }
	    });
	}


//confirm Edit Changes
function checkInDocument(fileEntryId,filefolderId,uploaderUserId) {
	debugger;
	checkInDocumentFileEntryId = fileEntryId;
	checkInDocumentfilefolderId = filefolderId;
	checkInDocumentUploaderUserId = uploaderUserId;
    $('#checkInDocumentModal').modal('show');
}

$(document).on("click", "#saveCheckInBtn", function () {
	debugger;
	var versionType = $("input[name='versionType']:checked").val();
	var versionNotes = $("#versionNotes").val();
    if (checkInDocumentFileEntryId === null || checkInDocumentfilefolderId === null || checkInDocumentUploaderUserId==null) {
    	return;
    }
    saveCheckInBtn(checkInDocumentFileEntryId,checkInDocumentfilefolderId,versionType,versionNotes,checkInDocumentUploaderUserId);
});

function saveCheckInBtn(fileEntryId,currentFolderId,versionType,versionNotes,uploaderUserId) {
	 debugger;
	    $.ajax({
	        url: "${checkInDocumentURL}",
	        type: "GET",
	        data: {
	            "<portlet:namespace/>fileEntryId": fileEntryId,
	            "<portlet:namespace/>versionType": versionType,
	            "<portlet:namespace/>versionNotes": versionNotes
	        },
	        success: function(response) {
	        	debugger;
	            if (response.includes("success")) {
	            	 $('#checkInDocumentModal').modal('hide');
	            	 Liferay.Util.openToast({message: "Document check in successfully.", type: 'success'});
	            	 const folderId = sessionStorage.getItem("folderId");
	            	 addFileHistory(folderId, "Edit", "", "Pending", "");
	            	 assigneTaskForWorkflow(fileEntryId, uploaderUserId, "Edit");
	                fetchAssignedFiles(currentFolderId); // refresh table
	            } else {
	                alert("Failed to check in document: " + response);
	            }
	        },
	        error: function(xhr, status, error) {
	            alert("Error while checking in document: " + error);
	        }
	    });
	}
	
	
	//cancel edit changes
	
	function checkOutDocument(fileEntryId,filefolderId) {
	debugger;
	checkOutDocumentFileEntryId = fileEntryId;
	checkOutDocumentfilefolderId = filefolderId;
    $('#discardChangesModal').modal('show');
  }
	
	$(document).on("click", "#confirmDiscard", function () {
		debugger;
	    if (checkOutDocumentFileEntryId === null || checkOutDocumentfilefolderId === null) {
	    	return;
	    }
	    discardChanges(checkOutDocumentFileEntryId,checkOutDocumentfilefolderId);
	});

	function discardChanges(fileEntryId,currentFolderId) {
		 debugger;
		    $.ajax({
		        url: "${discardChangesURL}",
		        type: "GET",
		        data: {
		            "<portlet:namespace/>fileEntryId": fileEntryId,
		        },
		        success: function(response) {
		        	debugger;
		        	 var res = (typeof response === 'string') ? JSON.parse(response) : response;
		             if (res.status === "success") {
		            	 $('#discardChangesModal').modal('hide');
		            	 Liferay.Util.openToast({message: "Document discarded successfully.", type: 'success'});
		            	/*  const folderId = sessionStorage.getItem("folderId");
		            	 addFileHistory(folderId, "Edit", "", "Pending", "");
		            	 assigneTaskForWorkflow(fileEntryId, uploaderUserId, "Edit"); */
		                fetchAssignedFiles(currentFolderId); // refresh table
		            } else {
		                alert("Failed to check out document: " + response);
		            }
		        },
		        error: function(xhr, status, error) {
		            alert("Error while checking out document: " + error);
		        }
		    });
		}

	
//Delete Document
function deleteDoc(button,fileEntryId,filefolderId,documentName) {
    deleteDocFileEntryId = fileEntryId;
    deleteDocfilefolderId = filefolderId;
    deleteDocumentName=documentName;
    deleteDocRowReference = $(button).closest("tr");
    $('#deleteDocModal').modal('show');
}

$(document).on("click", "#confirmDeleteDocButton", function () {
	debugger;
    if (deleteDocRowReference === null || deleteDocFileEntryId === null || deleteDocfilefolderId === null) {
    	return;
    }
    deleteDocument(deleteDocFileEntryId,"","MidWorkFlow",deleteDocfilefolderId,deleteDocumentName);
});

function deleteDocument(fileId,fileElement,comment,filefolderId,deleteDocumentName) {
	debugger;
    fetch("/o/headless-delivery/v1.0/documents/" + fileId, {
        method: "DELETE",
        headers: {
            "x-csrf-token": Liferay.authToken  
        },
    })
    .then(function(response) {
    	if (response.ok) {
    		debugger;
            console.log("Deleted document:", fileId);
            if(comment!="MidWorkFlow"){
            if (fileElement) fileElement.remove();
            const reviewGrid = document.querySelector('#step3 .review-grid');
            const reviewCards = reviewGrid.querySelectorAll('.review-item');
            reviewCards.forEach(card => {
                const btn = card.querySelector('.download-file');
                if (btn && btn.dataset.id == fileId) {
                    card.remove();
                }
            });
           } if(comment=="MidWorkFlow"){
        	   debugger;
        	   $('#deleteDocModal').modal('hide');
        	   addFileHistory(filefolderId,"Document Deleted","","Delete","",deleteDocumentName);
        	   fetchAssignedFiles(filefolderId);
           }
            Liferay.Util.openToast({message: "Document deleted successfully.", type: 'success'});
        } else {
            console.error("Failed to delete file " + fileId + ": " + response.status);
            Liferay.Util.openToast({message: "Failed to delete. Please try again.", type: 'danger'});
        }
    })
    .catch(function(error) {
        console.error("Error deleting file: " + error);
    });
}


//Add Document Code inside file 
$(document).on("click", "#confirmUploadButton", function () {
	debugger;
	let docName=$("#uploadDocumentName").val();
	let docDescription=$("#uplaodDocumentDescription").val();
	const input = document.getElementById("newUploadFile");
	const folderId = sessionStorage.getItem("folderId");
	const folderCreatorId = sessionStorage.getItem("folderCreatorId");
	const file = input.files[0];
    if (folderCreatorId === null || docDescription.trim() === '' || docName.trim() === '' || !file){
    	if(docName.trim() === ''){
    		$("#uploadDocumentNameValidation").removeClass("hide");
    	}else{
    		$("#uploadDocumentNameValidation").addClass("hide");
    	}
    	if(docDescription.trim() === ''){
    		$("#uplaodDocumentDescriptionValidation").removeClass("hide");
    	}else{
    		$("#uplaodDocumentDescriptionValidation").addClass("hide");
    	}
    	if(docDescription.trim() === ''){
    		$("#newUploadFileValidation").removeClass("hide");
    	}else{
    		$("#newUploadFileValidation").addClass("hide");
    	}
    	 if (!file) {
    		$("#newUploadFileValidation").removeClass("hide");
    	}else{
    		$("#newUploadFileValidation").addClass("hide");
    	}
    	return;
    }
    uploadDocuments("newUploadFile",docName,docDescription,folderId,"MidWorkflow",folderCreatorId);
});


//common code for upload document
async function uploadDocuments(inputId,docName,docDesc,folderId,comment,folderCreatorId) {
	debugger;
	  const input = document.getElementById(inputId);
	  const file = input.files[0];

	  console.log("Selected file:", file);

	  if (!file) {
	    alert("Please choose a file to upload.");
	    return;
	  }
	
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
	    	debugger;
	      const result = await response.json();
	      console.log("Upload Success:", result);
	      addFileHistory(folderId,"Document Added","","Pending","",result.title);
	  	  Liferay.Util.openToast({message: "Document has been uploaded successfully.", type: 'success'});
	  	var currentUserId = String(<%= themeDisplay.getUserId() %>);
	  	    if (folderCreatorId) {
	  	    	debugger;
	  	        if (folderCreatorId === currentUserId) {
	  	        	debugger;
	  	            assigneTaskForWorkflow(result.id, result.creator.id, "Upload", comment);
	  	        }
	  	    } else {
	  	        assigneTaskForWorkflow(result.id, result.creator.id, "Upload", comment);
	  	    }
	  	  input.value = "";
	  	  $("#documentName").val("");
	  	  $("#documentDescription").val("");
	  	  $("#uploadDocumentName").val("");
	  	  $("#uplaodDocumentDescription").val("");
	  	  $("#fileList").empty();

	  	  
	  	 if(comment!="MidWorkflow"){
	  		 debugger;
	  	  addReviewCard(result);
	  	  const uploadedFiles = document.getElementById("uploadedFiles"); // container div
	      if (uploadedFiles) {
	    	  var fileName = result.title;
	    	  var sizeText = formatFileSize(result.sizeInBytes);
	    	  var fileExtension = result.fileExtension ? result.fileExtension.toLowerCase() : '';
	    	  var fileIcon = 'fa-file';

	    	  if (fileExtension === 'pdf') fileIcon = 'fa-file-pdf';
	    	  else if (['doc', 'docx'].indexOf(fileExtension) !== -1) fileIcon = 'fa-file-word';
	    	  else if (['xls', 'xlsx'].indexOf(fileExtension) !== -1) fileIcon = 'fa-file-excel';
	    	  else if (['jpg','jpeg','png','gif'].indexOf(fileExtension) !== -1) fileIcon = 'fa-file-image';

	    	  var fileItem = document.createElement('div');
	    	  fileItem.className = 'file-item';

	    	  fileItem.innerHTML =
	    	      '<div class="file-info">' +
	    	          '<i class="fas ' + fileIcon + ' file-icon"></i>' +
	    	          '<div class="file-details">' +
	    	              '<div class="file-name">' + fileName + '</div>' +
	    	              '<div class="file-size">' + sizeText + '</div>' +
	    	          '</div>' +
	    	      '</div>' +
	    	      '<div class="file-actions">' +
	    	          '<button class="btn btn-danger delete-file" data-id="' + result.id + '">' +
	    	              '<i class="fas fa-trash"></i>' +
	    	          '</button>' +
	    	      '</div>';
	    	      
	    	   // After creating fileItem
	    	      fileItem.querySelector('.delete-file').addEventListener('click', function() {
	    	          const docId = this.dataset.id;
	    	          const index = parseInt(this.dataset.index); 
	    	          const fileElement = this.closest('.file-item');

	    	          deleteDocument(docId,fileElement);
	    	      });
	    	  uploadedFiles.prepend(fileItem);
	      }
	      document.getElementById('fileInput').value = ''; // reset input
	      selectedFileName.textContent = ''; 
	  	 } 
	    }else {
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
	
	//assigning task while uplaod document
	
	function assigneTaskForWorkflow(fileEntryId, userId,comment,extraInfo){
	debugger;
	    $.ajax({
	        type: "POST",
	        url: "${assigneTaskForWorkflowURL}",
	        data: {
	            "<portlet:namespace/>fileEntryId": fileEntryId,
	            "<portlet:namespace/>userId": userId,
	            "<portlet:namespace/>comment": comment,
	            "<portlet:namespace/>extraInfo": extraInfo
	        },
	        success: function(response) {
	        	debugger;
	        	var folderId = response.folderId;
                var assignUserId = response.assignedUserId;
	        	addFileHistory(folderId,"Assign",assignUserId,"Review");
	        },
	        error: function(xhr) {
	        }
	    });
	}
	
	//adding File History at every needed step
	
	function addFileHistory(folderId,actionType,performedToUserId,statusAfterAction,reason,fileName){
		debugger;
		 $.ajax({
		        type: "POST",
		        url: "${addFileHistoryUrl}",
		        data: {
		            "<portlet:namespace/>actionType": actionType,
		            "<portlet:namespace/>folderId": folderId,
		            "<portlet:namespace/>performedToUserId": performedToUserId,
		            "<portlet:namespace/>statusAfterAction": statusAfterAction,
		            "<portlet:namespace/>reason": reason,
		            "<portlet:namespace/>fileName": fileName
		        },
		        success: function(result) { 
		        	debugger;
		        },
		        error: function() {
		            Liferay.Util.openToast({message: "Error while submitting comment.", type: 'danger'});
		        }
		    });
		}
	
	//Show Document history
	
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
	
	//Get Related File Code
	
  function getRelatedFiles() {
    debugger;
    var folderId = sessionStorage.getItem("folderId");

    $.ajax({
        type: "POST",
        url: "${getRelatedFilesUrl}",
        data: {
            "<portlet:namespace/>folderId": folderId
        },
        success: function (result) {
            debugger;
            $("#relatedDocumentsContainer").empty(); // Clear old content

            //  Case 1: If backend returns multiple folders
            if (result.relatedFolders && result.relatedFolders.length > 0) {

                result.relatedFolders.forEach(function (folder) {
                    var folderName = folder.name || "Not Available";
                    var folderDescription = folder.description || "Not Available";
                    var createdBy = folder.createdByUserName || "Not Available";
                    var createdDate = folder.createdDate || "Not Available";
                    var modifiedDate = folder.modifiedDate || "Not Available";
                    var finalApprovedName = folder.finalApprovedName || "Not Available";

                    // Build folder card
                    var folderHTML = '';
                    folderHTML += '<div class="document-card mb-3 p-3 shadow-sm rounded border">';
                    folderHTML += '  <div class="document-card-header d-flex justify-content-between align-items-center">';
                    folderHTML += '    <h5 class="document-card-title m-0">';
                    folderHTML += '      <i class="fas fa-folder-open text-warning me-2"></i>' + folderName;
                    folderHTML += '    </h5>';
                    folderHTML += '    <span class="badge bg-success">Approved File</span>';
                    folderHTML += '  </div>';

                    folderHTML += '  <div class="document-card-body mt-3">';
                    folderHTML += '    <div class="row mb-2">';
                    folderHTML += '      <div class="col-md-6"><strong>Description:</strong> ' + folderDescription + '</div>';
                    folderHTML += '      <div class="col-md-6"><strong>Created By:</strong> ' + createdBy + '</div>';
                    folderHTML += '    </div>';
                    folderHTML += '    <div class="row mb-2">';
                    folderHTML += '      <div class="col-md-6"><strong>Created Date:</strong> ' + createdDate + '</div>';
                    folderHTML += '      <div class="col-md-6"><strong>Last Modified:</strong> ' + modifiedDate + '</div>';
                    folderHTML += '    </div>';
                    folderHTML += '    <div class="row">';
                    folderHTML += '      <div class="col-md-12"><strong>File Approver Name:</strong> ' + finalApprovedName + '</div>';
                    folderHTML += '    </div>';
                    folderHTML += '  </div>';

                    folderHTML += '  <div class="document-actions-full mt-3 text-end">';
                    folderHTML += '    <button class="btn btn-outline-success btn-sm" onclick="downloadRelatedFile(' + folder.folderId + ')">';
                    folderHTML += '      <i class="fas fa-download"></i> Download File';
                    folderHTML += '    </button>';
                    folderHTML += '  </div>';
                    folderHTML += '</div>';

                    $("#relatedDocumentsContainer").append(folderHTML);
                });

            }
            //  Case 2: Show message from backend
            else if (result.message) {
                var msg = result.message;
                var noDataHTML = '<div class="alert alert-warning text-center mt-3">' + msg + '</div>';
                $("#relatedDocumentsContainer").append(noDataHTML);
            }
            // Case 3: Nothing returned
            else {
                var noDataHTML = '<div class="alert alert-warning text-center mt-3">No related folder data available.</div>';
                $("#relatedDocumentsContainer").append(noDataHTML);
            }
        },
        error: function () {
            Liferay.Util.openToast({
                message: "Error while fetching related folder info.",
                type: 'danger'
            });
        }
    });
}
	
	//Get File History Code:-

  function getFileHistory(folderId) {
    debugger;
      $.ajax({
        type: "POST",
        url: "${getFileHistoryUrl}",
        data: {
            "<portlet:namespace/>folderId": folderId
        },
        success: function (result) {
            debugger;

            $("#activity").empty();

            if (result && result.history && result.history.length > 0) {
                var allHistory = result.history;
                // Split into recent (last 3) and all
                var recentHistory = allHistory.slice(-3).reverse(); 

                function buildTimelineItems(array) {
                    var html = "";
                    for (var i = 0; i < array.length; i++) {
                        var item = array[i];
                        var dateTime = formatDateTime(item.dateCreate);
                        var desc = item.actionType ? item.actionType : "Action Performed";
                        var user = item.performedByUserName ? item.performedByUserName : "N/A";
                        var status = item.statusAfterAction ? item.statusAfterAction : "Pending";
                        var comment = item.comments ? item.comments : "";

                        // Decide CSS class
                        var statusClass = "status-pending";
                        if (status.toLowerCase() === "completed" || status.toLowerCase() === "approved") {
                            statusClass = "status-completed";
                        } else if (status.toLowerCase() === "in progress") {
                            statusClass = "status-in-progress";
                        } else if (status.toLowerCase() === "rejected") {
                            statusClass = "status-rejected";
                        } else if (status.toLowerCase() === "review") {
                            statusClass = "status-review";
                        }

                        html += '<div class="activity-item">';
                        html += '  <div class="activity-date">' + dateTime + '</div>';
                        html += '  <div class="activity-desc">' + desc + '</div>';
                        html += '  <div class="activity-user">Performed by: ' + user + '</div>';
                        html += '  <div class="activity-comments">' + comment + '</div>';
                        html += '  <span class="activity-status ' + statusClass + '">' + status + '</span>';
                        html += '</div>';
                    }
                    return html;
                }

                var recentActivityHTML = '';
                recentActivityHTML += '<div class="activity-card">';
                recentActivityHTML += '   <h4>Recent Activity</h4>';
                recentActivityHTML += '   <div class="activity-timeline">';
                recentActivityHTML +=         buildTimelineItems(recentHistory);
                recentActivityHTML += '   </div>';
                recentActivityHTML += '</div>';

                var documentHistoryHTML = '';
                documentHistoryHTML += '<div class="activity-card">';
                documentHistoryHTML += '   <h4>File History</h4>';
                documentHistoryHTML += '   <div class="activity-timeline">';
                documentHistoryHTML +=         buildTimelineItems(allHistory);
                documentHistoryHTML += '   </div>';
                documentHistoryHTML += '</div>';

                var fullHTML = '';
                fullHTML += '<div class="activity-section">';
                fullHTML += recentActivityHTML;
                fullHTML += documentHistoryHTML;
                fullHTML += '</div>';

                $("#activity").append(fullHTML);
            } else {
                var noDataHTML = '';
                noDataHTML += '<div class="alert alert-warning text-center mt-3">';
                noDataHTML += 'No file history found for this folder.';
                noDataHTML += '</div>';
                $("#activity").append(noDataHTML);
            }
        },
        error: function () {
            Liferay.Util.openToast({
                message: "Error fetching File history.",
                type: "danger"
            });
        }
    });
}


	function formatDateTime(dateString) {
	    if (!dateString) return "N/A";
	
	    var date = new Date(dateString);
	    if (isNaN(date.getTime())) return "Invalid Date";
	
	    var options = {
	        year: "numeric",
	        month: "short",
	        day: "numeric",
	        hour: "2-digit",
	        minute: "2-digit",
	        hour12: true
	    };
	
	    return date.toLocaleString("en-US", options);
	}
	
	
	//Add File Comment Code
	
function submitFileComment(folderId, newFolderComment, commentId, extraInfo) {
	debugger;

	if (!newFolderComment) {
		alert("Please write a comment before submitting.");
		return;
	}

	$.ajax({
		type: "POST",
		url: "${submitFileCommentUrl}",
		data: {
			"<portlet:namespace/>newFolderComment": newFolderComment,
			"<portlet:namespace/>folderId": folderId,
			"<portlet:namespace/>commentId": commentId,
		},
		success: function (result) {
			debugger;

			if (result.status === "success") {
				var comment = result.comment;

				addFileHistory(folderId, "Comment", "", "Added Comment", newFolderComment);

				var formattedDate = comment.dateCreate
					? new Date(comment.dateCreate).toLocaleString("en-IN", {
						day: "2-digit",
						month: "short",
						year: "numeric",
						hour: "2-digit",
						minute: "2-digit",
						hour12: true
					  })
					: "No date";

				Liferay.Util.openToast({
					message: "Comment added successfully.",
					type: "success"
				});

				$("#commentsList").find(".no-comments").remove();

				// Build HTML for new comment or reply
				var commentHtml =
					'<div class="comment-item" data-comment-id="' + comment.commentId + '">' +
						'<div class="comment-header">' +
							'<span class="comment-user">' + comment.creatorName + '</span>' +
							'<span class="comment-time">' + formattedDate + '</span>' +
						'</div>' +
						'<div class="comment-text">' + comment.commentText + '</div>' +
						'<div class="comment-actions">' +
							'<button class="comment-action reply-btn">' +
								'<i class="fas fa-reply"></i> Reply' +
							'</button>' +
						'</div>' +
						'<div class="reply-form" style="display:none;">' +
							'<textarea class="form-control reply-text" rows="2" placeholder="Write a reply..."></textarea>' +
							'<button class="btn btn-comment mt-2 add-reply-btn">Add Reply</button>' +
						'</div>' +
					'</div>';

				// If it's a reply (extraInfo == "Reply"), add under parent comment
			if (extraInfo === "Reply") {
			    debugger;
			    var parentComment = $('.comment-item[data-comment-id="' + commentId + '"], .reply-item[data-comment-id="' + commentId + '"]');
			    
			    if (parentComment.length > 0) {
			        var replyContainer = parentComment.children(".replies-container").first();
			        
			        if (replyContainer.length === 0) {
			            replyContainer = $('<div class="replies-container ms-4 mt-2"></div>');
			            parentComment.append(replyContainer);
			        }
			
			        replyContainer.append(commentHtml);
			    }
			} else {
			    // Top-level comment
			    $("#commentsList").prepend(commentHtml);
			}


				// Clear inputs
				$("#newFolderComment").val("");
				$(".reply-form").hide();
			} else {
				Liferay.Util.openToast({
					message: "Failed to add comment. Please try again.",
					type: "danger"
				});
			}
		},
		error: function () {
			Liferay.Util.openToast({
				message: "Error while submitting comment.",
				type: "danger"
			});
		}
	});
}

//Get Comment code
function getFileComments(folderId) {
	debugger;
	console.log("Fetching comments for folderId:", folderId);

	$.ajax({
		type: "POST",
		url: "${getFileCommentUrl}",
		data: {
			"<portlet:namespace/>folderId": folderId
		},
		success: function (result) {
			debugger;

			console.group("getFileComments - API Response");

			var response = typeof result === "string" ? JSON.parse(result) : result;
			console.log("Raw Result:", result);
			console.log("Parsed Response:", response);

			var comments = response.comment || [];
			console.log(" Total Top-Level Comments:", comments.length);

			console.groupEnd();

			$("#commentsList").empty();

			if (comments.length === 0) {
				console.warn("No comments found for folderId:", folderId);
				$("#commentsList").append(
					"<p class='no-comments' style='color: gray;'>No comments available.</p>"
				);
				return;
			}

			 comments.reverse();
			// Recursive function to render replies of any depth
			function renderReplies(replies, level = 1) {
				console.group(" Rendering Replies - Level", level);
				console.log("Replies Count:", replies.length);
				var html = '<div class="replies-container ms-4 mt-2">';

				for (var i = 0; i < replies.length; i++) {
					var reply = replies[i];
					console.log("Reply (Level " + level + "):", reply);

					var replyDate = reply.dateCreate
						? new Date(reply.dateCreate).toLocaleString("en-IN", {
								day: "2-digit",
								month: "short",
								year: "numeric",
								hour: "2-digit",
								minute: "2-digit",
								hour12: true
						  })
						: "No date";

					html +=
						'<div class="comment-item reply-item mb-2" data-comment-id="' + reply.commentId + '">' +
							'<div class="comment-header">' +
								'<span class="comment-user fw-semibold">' + reply.creatorName + '</span>' +
								'<span class="comment-time text-muted small">' + replyDate + '</span>' +
							'</div>' +
							'<div class="comment-text">' + reply.commentText + '</div>' +
							'<div class="comment-actions">' +
								'<button class="comment-action reply-btn"><i class="fas fa-reply"></i> Reply</button>' +
							'</div>' +
							'<div class="reply-form mt-2" style="display:none;">' +
								'<textarea class="form-control reply-text" rows="2" placeholder="Write a reply..."></textarea>' +
								'<button class="btn btn-sm btn-primary mt-1 add-reply-btn">Add Reply</button>' +
							'</div>';

					//  Recursive nested replies
					if (reply.replies && reply.replies.length > 0) {
						html += renderReplies(reply.replies, level + 1);
					}

					html += '</div>'; // close .comment-item
				}

				html += '</div>'; // close .replies-container
				console.groupEnd();
				return html;
			}

			//  Render top-level comments
			console.group("Rendering Top-Level Comments");
			for (var i = 0; i < comments.length; i++) {
				var comment = comments[i];
				console.log("Comment:", comment);

				var formattedDate = comment.dateCreate
					? new Date(comment.dateCreate).toLocaleString("en-IN", {
							day: "2-digit",
							month: "short",
							year: "numeric",
							hour: "2-digit",
							minute: "2-digit",
							hour12: true
					  })
					: "No date";

				var repliesHtml = "";
				if (comment.replies && comment.replies.length > 0) {
					console.log("Rendering replies for commentId:", comment.commentId);
					repliesHtml = renderReplies(comment.replies, 1);
				}

				var commentHtml =
					'<div class="comment-item mb-3" data-comment-id="' + comment.commentId + '">' +
						'<div class="comment-header">' +
							'<span class="comment-user fw-semibold">' + comment.creatorName + '</span>' +
							'<span class="comment-time text-muted small">' + formattedDate + '</span>' +
						'</div>' +
						'<div class="comment-text">' + comment.commentText + '</div>' +
						'<div class="comment-actions">' +
							'<button class="comment-action reply-btn"><i class="fas fa-reply"></i> Reply</button>' +
						'</div>' +
						'<div class="reply-form mt-2" style="display:none;">' +
							'<textarea class="form-control reply-text" rows="2" placeholder="Write a reply..."></textarea>' +
							'<button class="btn btn-sm btn-primary mt-1 add-reply-btn">Add Reply</button>' +
						'</div>' +
						repliesHtml + // nested replies container
					'</div>';

				$("#commentsList").append(commentHtml);
			}
			console.groupEnd();
			console.log(" Comments rendered successfully.");
		},
		error: function (xhr, status, error) {
			console.error("Error fetching comments:", error);
			Liferay.Util.openToast({
				message: "Error while showing comments.",
				type: "danger"
			});
		}
	});
}


//reply functionality

$(document).on("click", ".reply-btn", function () {
    debugger;
    // Works for both main comments and nested replies
    var parent = $(this).closest(".comment-item, .reply-item");
    var replyForm = parent.children(".reply-form");
    replyForm.toggle(); // show/hide reply textarea
});


$(document).on("click", ".add-reply-btn", function () {
	debugger;
	    var parent = $(this).closest(".comment-item, .reply-item");
	    var replyText = parent.find(".reply-text").val().trim();
	    var commentId = parent.data("comment-id"); // from comment-item attribute
	    const folderId = sessionStorage.getItem("folderId");

	    if (!replyText) {
	        alert("Please enter a reply before submitting.");
	        return;
	    }
	    submitFileComment(folderId,replyText,commentId,"Reply");
	    
});

//return for correction code

 function returnForCorrection(fileEntryId,taskId) {
	returnForCorrectionId = taskId;
    returnForCorrectionFileEntryId = fileEntryId;
    $('#returnCorrectionModal').modal('show');
}

 $(document).on("click", "#confirmReturn", function () {
		debugger;
	let comment=$("#correctionReason").val();
	const folderId = sessionStorage.getItem("folderId");
    if (returnForCorrectionId === null || returnForCorrectionFileEntryId === null || comment.trim() === '') {
    	$("#rejection-validation").removeClass("hide");
    	return;
    }
    $("#rejection-validation").addClass("hide");
    updateDocumentStatus(returnForCorrectionFileEntryId,returnForCorrectionId,"return","",comment,folderId);
}); 

 
 //common code for approve, reject, return, assign
 function updateDocumentStatus(fileEntryId,taskId, action,assignUserId,comment,folderId) {
   debugger;
	 $.ajax({
	     type: "POST",
	     url: "${updateDocumentStatusUrl}",
	     data: {
	         "<portlet:namespace/>taskId": taskId,
	         "<portlet:namespace/>action": action,
	         "<portlet:namespace/>fileEntryId": fileEntryId,
	         "<portlet:namespace/>assignUserId": assignUserId,
	         "<portlet:namespace/>comment": comment,
	         "<portlet:namespace/>folderId": folderId
	     },
	     success: function(response) {
	     	 try {
	              // If response is string, parse it
	              if (typeof response === "string") {
	                  response = JSON.parse(response);
	              }
	
	              if (response.status === "success") {
	             	 if(action=="assign"){
	             	 addFileHistory(folderId,"Assign",assignUserId,"Review");
	             	 }else if(action=="approve"){
	                  addFileHistory(folderId,"Approved","","Approved"); 
	             	 }else if(action=="reject"){
	             	 addFileHistory(folderId,"Rejected",response.creatorId,"Rejected",comment); 
	             	 }else if(action=="return"){
	             	 addFileHistory(folderId,"Return for correction",response.creatorId,"Return for correction",comment); 
	             	 }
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
	
 //Get All Users Under Nho
 
 function getUsers(){
		debugger;
		$.ajax({
			type: "POST",
			url: "${getUsersUrl}",
			data: {
			},
			success: function (result) {
				debugger;
				 nhoUsers = result.users || [];
	       },
			error: function () {
			}
		});
	}

// @ suggestion for users code
let selectedIndex = -1;

$(document).on('keyup', '.mention-textarea', function (e) {
    const $textarea = $(this);
    const val = $textarea.val();
    const cursorPos = this.selectionStart;

    // Determine corresponding suggestion list
    let $list;
    if ($textarea.attr('id') === 'newFolderComment') $list = $("#userSuggestions");
    else if ($textarea.attr('id') === 'newComment') $list = $("#newUserSuggestions");
    else $list = $textarea.siblings('ul.mention-suggestions'); // replies

    const items = $list.find(".suggestion-item");

    // Arrow key navigation
    if ($list.is(":visible") && items.length > 0) {
        if (e.key === "ArrowDown") {
            e.preventDefault();
            selectedIndex = (selectedIndex + 1) % items.length;
            highlightItem(items);
            ensureVisible(items.eq(selectedIndex), $list);
            return;
        } else if (e.key === "ArrowUp") {
            e.preventDefault();
            selectedIndex = (selectedIndex - 1 + items.length) % items.length;
            highlightItem(items);
            ensureVisible(items.eq(selectedIndex), $list);
            return;
        } else if (e.key === "Enter" && selectedIndex >= 0) {
            e.preventDefault();
            e.stopPropagation();
            const name = items.eq(selectedIndex).text().trim();
            insertMention($textarea[0], name, $list);
            return;
        }
    }

    // Detect @mention
    const beforeCursor = val.substring(0, cursorPos);
    const match = beforeCursor.match(/@(\w*)$/);

    if (match) {
        const searchText = match[1].toLowerCase();
        showSuggestions($textarea, searchText, $list);
    } else {
        $list.hide();
        selectedIndex = -1;
    }
});

function showSuggestions($textarea, filterText, $list) {
    $list.empty();
    selectedIndex = -1;

    const filtered = nhoUsers.filter(u => u.fullName.toLowerCase().startsWith(filterText));
    if (filtered.length === 0) {
        $list.hide();
        return;
    }

    filtered.forEach(u => {
        $list.append(
            "<li class='suggestion-item' style='padding:8px 12px; cursor:pointer; background:#fff; color:#000;'>" +
            "<i class='bi bi-person-circle me-2'></i>" + u.fullName +
            "</li>"
        );
    });

    const offset = $textarea.position();
    $list.css({
      /*   position: "absolute", */
        background: "#fff",
        border: "1px solid #dee2e6",
        borderRadius: "0.375rem",
        padding: "0",
        listStyle: "none",
        zIndex: 99999,
        top: offset.top - 160,
        left: offset.left,
        width: $textarea.outerWidth(),
        maxHeight: "150px",
        overflowY: "auto",
        display: "block",
        boxShadow: "0 4px 12px rgba(0,0,0,0.15)"
    });

    // Hover effect
    $list.find(".suggestion-item").hover(
        function () {
            $list.find(".suggestion-item").removeClass("active-item").css("background-color", "#fff");
            $(this).addClass("active-item").css("background-color", "#e9ecef");
            selectedIndex = $(this).index();
        },
        function () {
            if (!$(this).hasClass("active-item")) $(this).css("background-color", "#fff");
        }
    );
}

function highlightItem(items) {
    items.removeClass("active-item").css("background-color", "#fff");
    items.eq(selectedIndex).addClass("active-item").css("background-color", "#e9ecef");
}

function ensureVisible($item, $container) {
    const itemTop = $item.position().top;
    const itemBottom = itemTop + $item.outerHeight();
    const containerScrollTop = $container.scrollTop();
    const containerHeight = $container.height();

    if (itemBottom > containerHeight) $container.scrollTop(containerScrollTop + (itemBottom - containerHeight));
    else if (itemTop < 0) $container.scrollTop(containerScrollTop + itemTop);
}

function insertMention(textarea, name, $list) {
    const text = textarea.value;
    let cursorPos = textarea.selectionStart;
    
    if (text.charAt(cursorPos - 1) === "\n") {
        textarea.value = text.slice(0, cursorPos - 1) + text.slice(cursorPos);
        cursorPos = cursorPos - 1;
    }
    const before = textarea.value.substring(0, cursorPos);
    const after = textarea.value.substring(cursorPos);

    // Replace the @mention with selected name
    const newBefore = before.replace(/@(\w*)$/, "@" + name + " "); 

    textarea.value = newBefore + after;

    // Move cursor to end of inserted mention
    const newCursorPos = newBefore.length;
    textarea.setSelectionRange(newCursorPos, newCursorPos);

    // Hide suggestion list
    $list.hide();

    selectedIndex = -1;

    textarea.focus();
}

$(document).on('click', '.suggestion-item', function () {
    const name = $(this).text().trim();
    const $list = $(this).closest('ul');
    const $textarea = $list.siblings('.mention-textarea');
    insertMention($textarea[0], name, $list);
});

// Hide suggestion list on outside click
$(document).on('click', function (e) {
    if (!$(e.target).closest('.mention-suggestions, .mention-textarea').length) {
    	$('.suggestion-item').hide();
        selectedIndex = -1;
    }
});
 
//Get File Details code

function getFolderDetails(folderId) {
    $.ajax({
        type: "POST",
        url: "${getFolderDetailsURL}",
        data: {
            "<portlet:namespace/>folderId": folderId
        },
        success: function (response) {
            debugger;
            console.log("Folder Details:", response);

            if (response) {
                $("#fileType").text(response.fileType || "-");
                $("#createdBy").text(response.createdBy || "-");
                $("#ownerBy").text(response.createdBy || "-");
                $("#creatorDepartment").text(response.creatorDepartment || "-");
                $("#reviewingAuthority").text(response.approverName || "-");
                $("#department").text(response.approverDepartment || "-");
                $("#currentAssigned").text(response.assignedUserName || "-");
                $("#currentDepartment").text(response.assignedDepartment || "-");
                $("#documentStatus").text(response.status || "-");
                $("#submissionDate").text(response.submissionDate || "-");

                // Optional extras
                $("#documentYear").text(response.documentYear || "-");
                $("#financialYear").text(response.financialYear || "-");
            }
        },
        error: function (xhr, status, error) {
            console.error("Error fetching folder details:", error);
        }
    });
}

//Export File to zip code
function exportFile(folderId) {
    debugger;
    var url = "${exportFileUrl}&<portlet:namespace/>folderId=" + folderId;
    window.location.href = url;  
}

//export related file to zip
function downloadRelatedFile(folderId) {
    debugger;
    var url = "${exportFileUrl}&<portlet:namespace/>folderId=" + folderId;
    window.location.href = url;  
}

//populate users 
 $(document).on("change", "#departmentDropdown", function() {
        var orgId = $(this).val();
        populateUsers(orgId); 
    });

 function populateUsers(orgId) {
	    var $userDropdown = $("#assignUserDropdown");
	    var $finalDropdown = $("#final-approved-name"); // second dropdown

	    $userDropdown.empty().append('<option value="">Select User</option>');
	    $finalDropdown.empty().append('<option value="">Select User</option>');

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
	                var option = $('<option>', { value: user.userId, text: user.fullName });

	                // Append to both dropdowns
	                $userDropdown.append(option.clone()); 
	                $finalDropdown.append(option);
	            });
	        },
	        error: function() {
	            console.error("Failed to fetch users");
	        }
	    });
	}

//reupload Document Code

	var reuploadRowReference = null;
	var reuploadId = null;
	var reuploadFileEntryId=null;
	var reuploadDocumentName=null;
	var reuploadDocumentDescription=null;

function openReuploadDialog(button, id,fileEntryId,documentName, documentDescription) {
	debugger;
	reuploadId = id;
	reuploadFileEntryId = fileEntryId;
	reuploadRowReference = $(button).closest("tr");
	reuploadDocumentName = documentName;
	reuploadDocumentDescription = documentDescription;
    $('#reuploadModal').modal('show');
}

$(document).on("click", "#confirmReupload", async function () {
	 var inputId="reuploadFile";
	 const input = document.getElementById(inputId);
	 const file = input.files[0];
   if (reuploadId === null || reuploadRowReference === null || reuploadDocumentName === null || reuploadFileEntryId === null || reuploadDocumentDescription === null || file === null)return;
    reuploadDocumentFile(file, reuploadId, reuploadFileEntryId,reuploadDocumentName,reuploadDocumentDescription);
/*    await reuploadDocumentFile(file, reuploadId, reuploadFileEntryId,reuploadDocumentName,reuploadDocumentDescription); */
});

/* async function reuploadDocumentFile(file, taskId, fileEntryId,documentName,description) {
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
            $("#reuploadFile").val("");
            $('#reuploadModal').modal('hide');
            console.log("Document re-uploaded successfully:", result);
            Liferay.Util.openToast({ message: "Document has been re-uploaded successfully.", type: "success" });
            assigneTaskForWorkflow(result.id,result.creator.id,"ReUpload");
            addFileHistory(result.documentFolderId,"ReUpload Document","","Pending","",result.title);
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
} */

function reuploadDocumentFile(file, taskId, fileEntryId, documentName, description) {
    debugger;
    if (!file) {
        alert("Please choose a file to re-upload.");
        return;
    }

    console.log("Selected file for re-upload:", file);

    const { finalName } = generateSafeFileName(file);
    const renamedFile = new File([file], finalName, { type: file.type });

    const formData = new FormData();
    formData.append("<portlet:namespace/>file", renamedFile);
    formData.append("<portlet:namespace/>fileEntryId", fileEntryId);
    formData.append("<portlet:namespace/>documentName", documentName);
    formData.append("<portlet:namespace/>description", description);
    formData.append("<portlet:namespace/>taskId", taskId);

    $.ajax({
        type: "POST",
        enctype: "multipart/form-data",
        url: "${reuploadDocumentFileURL}",
        data: formData,
        processData: false,
        contentType: false,
        cache: false,
        success: function (response) {
        	debugger;
            console.log("Document Re-upload Response:", response);
            let jsonResponse = response;

            if (typeof response === "string") {
                try {
                    jsonResponse = JSON.parse(response);
                } catch (e) {
                    console.error("Invalid JSON:", e);
                }
            }

            if (jsonResponse && jsonResponse.success) {
                //  Extract values returned from backend
                const folderId = jsonResponse.folderId;
                const creatorId = jsonResponse.creatorId;

                // Close modal and reset input
                $("#reuploadFile").val("");
                $('#reuploadModal').modal('hide');

                Liferay.Util.openToast({
                    message: "Document re-uploaded successfully and new version created.",
                    type: "success"
                });

                //  Update file assignment workflow
                assigneTaskForWorkflow(
                    fileEntryId,
                    creatorId,     // use backend creatorId
                    "ReUpload"
                );

                //  Add to file history log
                addFileHistory(
                    folderId,       // from backend
                    "ReUpload Document",
                    "",
                    "Pending",
                    "",
                    documentName
                );
                fetchAssignedFiles(folderId);

            } else {
                Liferay.Util.openToast({
                    message: "Re-upload failed: " + (response.message || "Unknown error"),
                    type: "danger"
                });
            }
        },
        error: function (xhr, status, error) {
            console.error("Error during re-upload:", error);
            Liferay.Util.openToast({
                message: "Error during file re-upload.",
                type: "danger"
            });
        }
    });
}



//Comment code

let headers = {
    "Content-Type": "application/json",
    "x-csrf-token": Liferay.authToken
};
let currentDocumentId = null;

// Open comment modal
function aboutComments(fileEntryId) {
    debugger;
    console.log("Opening comments for fileEntryId:", fileEntryId);
    currentDocumentId = fileEntryId;
    $("#commentModal").modal("show");
    $("#commentsContainer").html("<p>Loading comments...</p>");
    fetchComments(fileEntryId);
}

// Fetch comments and nested replies
function fetchComments(documentId) {
    debugger;
    console.log("Fetching comments for documentId:", documentId);

    fetch('/o/headless-delivery/v1.0/documents/' + documentId + '/comments', { headers })
        .then(res => {
            console.log("Fetch comments response status:", res.status);
            return res.json();
        })
        .then(data => {
            console.log("Comments data received:", data);
            let comments = data.items || [];
            if (comments.length === 0) {
                $("#commentsContainer").html('<p class="text-muted text-center mt-3">No comments yet. Be the first to comment!</p>');
                return;
            }
            Promise.all(comments.map(fetchReplies))
                .then(commentsWithReplies => {
                    console.log("Comments with nested replies:", commentsWithReplies);
                    renderComments(commentsWithReplies);
                });
        })
        .catch(err => {
            console.error("Error fetching comments:", err);
            $("#commentsContainer").html('<p class="text-danger">'+err.message+'</p>');
        });
}

// Fetch replies of a comment recursively
function fetchReplies(comment) {
    debugger;
    console.log("Fetching replies for commentId:", comment.id);

    return fetch('/o/headless-delivery/v1.0/comments/' + comment.id + '/comments', { headers })
        .then(res => {
            console.log("Fetch replies response for commentId", comment.id, "status:", res.status);
            return res.json();
        })
        .then(replyData => {
            console.log("Replies received for commentId", comment.id, ":", replyData.items);
            let replies = replyData.items || [];
            return Promise.all(replies.map(fetchReplies)).then(nestedReplies => {
                comment.replies = nestedReplies;
                return comment;
            });
        });
}

// Render comments & nested replies
function renderComments(comments) {
    debugger;
    console.log("Rendering comments:", comments);

    function render(comment, level) {
        console.log("Rendering comment id:", comment.id, "level:", level);
        let margin = level * 20;

        // Format date
        let dateStr = comment.dateCreated ? new Date(comment.dateCreated).toLocaleString() : "";

        let html = '<div style="margin-left:' + margin + 'px; border-left:2px solid #ccc; padding-left:10px; margin-top:10px;">' +
                      '<p><strong>' + (comment.creator?.name || 'User') + '</strong> <small class="text-muted" style="font-size:0.8em;">' + dateStr + '</small></p>' +
                      '<p>' + comment.text + '</p>' +
                      '<button class="btn btn-sm btn-link" onclick="toggleReplyBox(' + comment.id + ')">Reply</button>' +
                      '<div id="replyBox-' + comment.id + '" style="display:none; margin-top:5px;">' +
                        '<textarea id="replyText-' + comment.id + '" class="form-control mention-textarea" placeholder="Write a reply..."></textarea>' +
                        '<ul id="replyUserSuggestions-' + comment.id + '" class="mention-suggestions" style="display:none; list-style:none; padding-left:5px; margin-top:2px;"></ul>' + // <-- added ul here
                        '<button class="btn btn-success btn-sm mt-1" onclick="postReply(' + comment.id + ')">Post Reply</button>' +
                      '</div>';
        if(comment.replies && comment.replies.length) {
            comment.replies.forEach(r => { html += render(r, level+1); });
        }
        html += '</div>';
        return html;
    }

    $("#commentsContainer").html(comments.map(c => render(c, 0)).join(''));
    console.log("Comments rendered in UI");
}



// Toggle reply box
function toggleReplyBox(commentId) {
    debugger;
    console.log("Toggling reply box for commentId:", commentId);
    $('#replyBox-' + commentId).toggle();
}

// Post new comment
 $(document).on("click", "#postCommentBtn", function () {
    debugger;
    let text = $('#newComment').val().trim();
    console.log("Posting new comment:", text);
    if(!text) return alert('Please write a comment');
    fetch('/o/headless-delivery/v1.0/documents/' + currentDocumentId + '/comments', {
        method: 'POST',
        headers: headers,
        body: JSON.stringify({text: text})
    }).then(res => { 
        console.log("Post comment response status:", res.status);
        if(res.ok) { 
            $('#newComment').val('');
            fetchComments(currentDocumentId);
        }
    }).catch(err => console.error("Error posting comment:", err));
});

// Post reply to a comment
function postReply(commentId) {
    debugger;
    let text = $('#replyText-' + commentId).val().trim();
    console.log("Posting reply for commentId:", commentId, "text:", text);
    if(!text) return alert('Please write something');
    fetch('/o/headless-delivery/v1.0/comments/' + commentId + '/comments', {
        method: 'POST',
        headers: headers,
        body: JSON.stringify({text: text})
    }).then(res => { 
        console.log("Post reply response status:", res.status);
        if(res.ok) fetchComments(currentDocumentId); 
    }).catch(err => console.error("Error posting reply:", err));
}



</script>
