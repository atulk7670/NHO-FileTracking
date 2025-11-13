<portlet:resourceURL var="assigneTaskForWorkflowURL" id="/assign/Task/URL"></portlet:resourceURL>
<portlet:resourceURL var="fetchAssignedFilesURL" id="fetch/assigned/files"></portlet:resourceURL>
<portlet:resourceURL var="fetchAssignedFoldersURL" id="fetch/assigned/folders"></portlet:resourceURL>
<portlet:resourceURL var="updateDocumentStatusUrl" id="update/document/status"></portlet:resourceURL>
<portlet:resourceURL var="populateUsersUrl" id="populate/user/url"></portlet:resourceURL>
<portlet:resourceURL var="reuploadDocumentFileUrl" id="reupload/document/url"></portlet:resourceURL>
<portlet:resourceURL var="submitFileCommentUrl" id="submit/file/comment/url"></portlet:resourceURL>
<portlet:resourceURL var="getFileCommentUrl" id="get/file/comment/url"></portlet:resourceURL>
<portlet:resourceURL var="addFileHistoryUrl" id="add/file/history/url"></portlet:resourceURL>
<portlet:resourceURL var="getFileHistoryUrl" id="get/file/history/url"></portlet:resourceURL>
<portlet:resourceURL var="getDocumentInsideFolderUrl" id="get/document/inside/folder"></portlet:resourceURL>
<portlet:resourceURL var="getOnlyOfficeEditURL" id="get/only/office/edit/url"></portlet:resourceURL>
<portlet:resourceURL var="checkInDocumentURL" id="check/in/doc/url"></portlet:resourceURL>
<portlet:resourceURL var="getUsersUrl" id="get/user/"></portlet:resourceURL>
<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<%if(friendlyURL=="document-workflow") {%>
<script>

$(document).ready(function() {
    $('#relatedTo').select2({
        placeholder: "Select related Documents",
        allowClear: true
    });
});
$(document).on('click', '#dropZone .upload-btn', function() {
    debugger;
    $('#fileInput').click();
});
$(document).on('change', '#fileInput', function(e) {
    const file = e.target.files[0];
    const $selectedFileName = $('#selectedFileName'); 

    if (file) {
        $selectedFileName.text(file.name)
            .css({
                'color': '#4caf50',
                'margin-top': '10px',
                'font-weight': 'bold'
            });
    } else {
        $selectedFileName.text('');
    }
});
$(document).on('click', '.prev-step', function() {
	debugger;
    const prevStep = parseInt($(this).data('prev'));
    goToSteps(prevStep);
});

/*Document folder Creation(File)*/


 let folderIdd= null;
 let isDraftMode = "true"; 
 let currentStep = 1;
 
 $(document).on("change", "#final-approved-dept", function() {
	    var orgId = $(this).val();
	    populateUsers(orgId); 
	});

 $(document).on("click", "#submitForm", function() {
	 $('#successModal').modal('show');
     isDraftMode = "false";
 });
 
 $(document).on("click", "#viewFilesBtn", function() {
	 window.location.href = '/files';
 });
 
 $(document).on("click", "#refreshBtn", function() {
	 location.reload();
 });
 
 async function handleFolderCreate() {
	 debugger;
	 submit = true;
    const folderName = document.getElementById("fileName").value.trim();
    const fileId = document.getElementById("fileId").value.trim();
    const filePriority = document.getElementById("file-priority").value.trim();
    const fileType = document.getElementById("fileType").value.trim();
    const folderDesc = document.getElementById("fileDescription").value.trim();
    var relatedToIds = $('#relatedTo').val();
    var folderRelatedTo = '';
    if (relatedToIds && relatedToIds.length > 0) {
    	folderRelatedTo = relatedToIds.join(',');
    }
    const folderApproverName = document.getElementById("final-approved-name").value.trim();
    const folderApproverDepartmentName = document.getElementById("final-approved-dept").value.trim();
    if (!folderName) {
		$("#folderNameValidation").removeClass("hide")
		submit = false;
	} else {
		$("#folderNameValidation").addClass("hide")
	}
    if (!fileId) {
		$("#fileIdValidation").removeClass("hide")
		submit = false;
	} else {
		$("#fileIdValidation").addClass("hide")
	}
    if (!filePriority || filePriority === "Select Priority") {
		$("#filePriorityValidation").removeClass("hide")
		submit = false;
	} else {
		$("#filePriorityValidation").addClass("hide")
	}
    if (!fileType) {
		$("#fileTypeValidation").removeClass("hide")
		submit = false;
	} else {
		$("#fileTypeValidation").addClass("hide")
	}
    if (!folderDesc) {
		$("#folderDescValidation").removeClass("hide")
		submit = false;
	} else {
		$("#folderDescValidation").addClass("hide")
	}
    if (!folderApproverName) {
		$("#folderApproverNameValidation").removeClass("hide")
		submit = false;
	} else {
		$("#folderApproverNameValidation").addClass("hide")
	}
    if (folderApproverDepartmentName=="Select department") {
		$("#folderApproverDepartmentNameValidation").removeClass("hide")
		submit = false;
	} else {
		$("#folderApproverDepartmentNameValidation").addClass("hide")
	}
    if (submit) {
    	 folderIdd =  await createFolderWithMetadata(folderName,fileType,folderDesc,folderRelatedTo,folderApproverName,folderApproverDepartmentName,fileId,filePriority,20117,isDraftMode);
	}
    if (folderIdd) {
    	debugger;
        console.log("Folder created successfully. Moving to next step...");
        const nextStep = 2;
        goToSteps(nextStep);
    }
    console.log("--folderIdd",folderIdd);
    return false; 
}
 
 async function createFolderWithMetadata(folderName,fileType, description, relatedTo, finalApprovedName, finalApprovedDept,fileId,filePriority, siteId, isDraftMode) {
	    debugger;
	    const currentUserId = Liferay.ThemeDisplay.getUserId();
	    const url = "/o/headless-delivery/v1.0/sites/" + siteId + "/document-folders";
	    isDraftMode = (isDraftMode === true || isDraftMode === "true");


	    console.log("Checking for existing folders for user:", currentUserId);

	    //  Check existing folders GET
	    const listResponse = await fetch(url + "?pageSize=200", {
	        method: "GET",
	        headers: { "x-csrf-token": Liferay.authToken },
	        credentials: "include"
	    });

	    if (!listResponse.ok) {
	        console.error("Failed to fetch existing folders:", listResponse.statusText);
	        throw new Error("Failed to fetch existing folders");
	    }

	    const listData = await listResponse.json();
	    console.log("Fetched folders:", listData.items);

	    const existingFolder = listData.items?.find(f =>
	    f.name?.trim().toLowerCase() === folderName?.trim().toLowerCase() &&
	    String(f.creator?.id) === String(currentUserId)
	);



	    //  Delete if draft
/* 	    if (existingFolder) {
	        console.log("Existing folder found:", existingFolder);
	        const deleteUrl = "/o/headless-delivery/v1.0/document-folders/" + existingFolder.id;
	        if (isDraftMode) {
	            console.log("Draft mode detected  deleting old folder");
	            const deleteResponse = await fetch(deleteUrl, {
	                method: "DELETE",
	                headers: { "x-csrf-token": Liferay.authToken },
	                credentials: "include"
	            });

	            if (!deleteResponse.ok) {
	                console.error("Failed to delete old folder:", deleteResponse.statusText);
	                throw new Error("Failed to delete old folder");
	            }

	            console.log("Old draft folder deleted successfully.");
	        } else {
	            console.warn("Duplicate folder detected in final mode!");
	            Liferay.Util.openToast({
	                message: "A folder with this name already exists!",
	                type: "danger"
	            });
	            throw new Error("Duplicate folder not allowed");
	        }
	    } */
	    
	    if (existingFolder) {
	        console.log("Existing folder found:", existingFolder);

	        if (isDraftMode) {
	            console.log("Draft mode detected  updating folder via PATCH");

	            const patchUrl = "/o/headless-delivery/v1.0/document-folders/" + existingFolder.id;

	            const updateBody = {
	                description: description,
	                customFields: [
	                    { name: "relatedTo", customValue: { data: relatedTo } },
	                    { name: "fileId", customValue: { data: fileId } },
	                    { name: "filePriority", customValue: { data: filePriority } },
	                    { name: "finalApprovedName", customValue: { data: finalApprovedName } },
	                    { name: "finalApprovedDepartment", customValue: { data: finalApprovedDept } },
	                    { name: "fileType", customValue: { data: fileType } },
	                    { name: "createdByCode", customValue: { data: "true" } }
	                ]
	            };

	            const patchResponse = await fetch(patchUrl, {
	                method: "PATCH",
	                body: JSON.stringify(updateBody),
	                headers: {
	                    "Content-Type": "application/json",
	                    "x-csrf-token": Liferay.authToken
	                },
	                credentials: "include"
	            });

	            if (!patchResponse.ok) {
	                const err = await patchResponse.text();
	                console.error("Failed to update existing folder:", err);
	                throw new Error("Folder update failed");
	            }

	            const updatedFolder = await patchResponse.json();
	            console.log("Folder updated successfully:", updatedFolder);
	            /* Liferay.Util.openToast({ message: "Draft File updated successfully.", type: "success" }); */
	            return updatedFolder.id;
	        } else {
	            console.warn("Duplicate file detected in final mode!");
	            Liferay.Util.openToast({
	                message: "A file with this name already exists",
	                type: "danger"
	            });
	            throw new Error("Duplicate file not allowed");
	        }
	    }


	    //  Create new folder POST
	    console.log("Creating new folder:", folderName);

	    const folderBody =
	        '{' +
	            '"name": "' + folderName + '",' +
	            '"description": "' + description + '",' +
	            '"viewableBy": "Anyone",' +
	            '"customFields": [' +
	                '{ "name": "relatedTo", "customValue": { "data": "' + relatedTo + '" } },' +
	                '{ "name": "fileId", "customValue": { "data": "' + fileId + '" } },' +
	                '{ "name": "filePriority", "customValue": { "data": "' + filePriority + '" } },' +
	                '{ "name": "finalApprovedName", "customValue": { "data": "' + finalApprovedName + '" } },' +
	                '{ "name": "finalApprovedDepartment", "customValue": { "data": "' + finalApprovedDept + '" } },' +
	                '{ "name": "fileType", "customValue": { "data": "' + fileType + '" } },' +
	                '{ "name": "createdByCode", "customValue": { "data": "' + "true" + '" } }' +
	            ']' +
	        '}';

	    const response = await fetch(url, {
	        method: "POST",
	        body: folderBody,
	        headers: {
	            "Content-Type": "application/json",
	            "x-csrf-token": Liferay.authToken
	        },
	        credentials: "include"
	    });

	    if (!response.ok) {
	        const errorText = await response.text();
	        try {
	            const errorObj = JSON.parse(errorText);
	            console.error("Folder creation failed:", errorObj);
	            Liferay.Util.openToast({ message: 'Upload failed! ' + errorObj.title, type: 'danger' });
	        } catch (e) {
	            console.error("Folder creation failed:", errorText);
	            Liferay.Util.openToast({ message: "Upload failed. Please try again.", type: 'danger' });
	        }
	        throw new Error("Folder creation failed: " + response.statusText);
	    }
	    
   	    const folderData = await response.json();
   	    addFileHistory(folderData.id,"Created","","Pending");
   	  /*   Liferay.Util.openToast({message: "File has been created successfully.", type: 'success'}); */
        console.log("Folder created successfully:", folderData);
	    return folderData.id;
	}




function handleUpload(){
	debugger;
	submit = true;
    const fileInputId = "fileInput";
    const docName = document.getElementById("documentName").value.trim();
    const docDesc = document.getElementById("documentDescription").value.trim();
    if (!docName) {
		$("#docNameValidation").removeClass("hide")
		submit = false;
	} else {
		$("#docNameValidation").addClass("hide")
	}
    if (!docDesc) {
		$("#docDescValidation").removeClass("hide")
		submit = false;
	} else {
		$("#docDescValidation").addClass("hide")
	}
    if(submit){
    uploadDocuments(fileInputId,docName,docDesc,folderIdd);
    }
    return false; 
}
  

function formatFileSize(bytes) {
    if (bytes === 0) return '0 Bytes';
    const k = 1024;
    const sizes = ['Bytes', 'KB', 'MB', 'GB'];
    const i = Math.floor(Math.log(bytes) / Math.log(k));
    return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
}

function addReviewCard(result) {
    const reviewGrid = document.querySelector('#step3 .review-grid');
 
    const card = document.createElement('div');
    card.className = 'review-item full-width';
 
    card.innerHTML =
        '<div class="review-summary">' +
        '<div class="doc-header">' +
            '<h5>Document Name</h5>' +
            '<button class="btn-download" data-id="' + result.id + '" title="Download">' +
                '<i class="fas fa-download"></i>' +
            '</button>' +
        '</div>' +
        '<p>' + (result.title|| '-') + '</p>' +
        '<h5>Document Description</h5>' +
        '<p>' + (result.description || '-') + '</p>' +
    '</div>';
 
    // Download functionality
    card.querySelector('.btn-download').addEventListener('click', function() {
        window.open(result.contentUrl, '_blank');
    });
 
    reviewGrid.appendChild(card);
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
	
function goToSteps(step) {
	 debugger;
	 
    if (step === 3) {
        const uploadedFiles = document.getElementById("uploadedFiles");
        const existingFiles = uploadedFiles.querySelectorAll('.file-item');

        //  Check if at least 1 file is uploaded
        if (existingFiles.length === 0) {
            alert("Please upload at least one document before proceeding.");
            return; // stop moving to next step
        }
      }
    if(step === 1){
    	isDraftMode = (isDraftMode === true || isDraftMode === "true");
    	if(isDraftMode){
    		$('#fileName').prop('disabled', true).css({
                'background-color': '#f5f5f5',
                'cursor': 'not-allowed',
                'opacity': '0.7'
            })
            .attr('title', 'This field is disabled');
    	}
    }
    // Update step indicators
   
     const steps = document.querySelectorAll('.step');
     const stepContents = document.querySelectorAll('.step-content');
    steps.forEach(s => {
        if (parseInt(s.dataset.step) === step) {
            s.classList.add('active');
        } else {
            s.classList.remove('active');
        }
        
        if (parseInt(s.dataset.step) < step) {
            s.classList.add('completed');
        } else {
            s.classList.remove('completed');
        }
    });
    
    // Update step contents
    stepContents.forEach(content => {
    	debugger;
    	if (content.id === 'step' + step){
            content.classList.add('active');
        } else {
            content.classList.remove('active');
        }
    });
    
    currentStep = step;
    
    // Update review section if we're on step 3
    if (step === 3) {
        updateReviewSection();
    }
}

function updateReviewSection() {
    document.getElementById('reviewFileName').textContent = document.getElementById('fileName').value || '-';
    document.getElementById('reviewFileId').textContent = document.getElementById('fileId').value || '-';
    document.getElementById('reviewFilePriority').textContent = document.getElementById('file-priority').value || '-';
    document.getElementById('reviewFileDescription').textContent = document.getElementById('fileDescription').value || '-';
    document.getElementById('reviewFileType').textContent =  document.getElementById('fileType').value || '-';
    document.getElementById('reviewRelatedTo').textContent = document.getElementById('relatedTo').options[document.getElementById('relatedTo').selectedIndex].text || '-';
    document.getElementById('reviewApproverDepartment').textContent = document.getElementById('final-approved-dept').options[document.getElementById('final-approved-dept').selectedIndex].text || '-';
    document.getElementById('reviewApproverName').textContent = document.getElementById('final-approved-name').options[document.getElementById('final-approved-name').selectedIndex].text || '-';
}


var deleteDocFileEntryId = null;
var deleteDocfileElement = null;
var deleteDocumentName = null;
var deleteDocfilefolderId = null;

function deleteDoc(fileEntryId,fileElement,filefolderId,documentName) {
    deleteDocFileEntryId = fileEntryId;
    deleteDocfileElement = fileElement;
    deleteDocumentName=documentName;
    deleteDocfilefolderId = filefolderId;
    $('#deleteDocModal').modal('show');
}

$(document).on("click", "#confirmDeleteDocButton", function () {
	debugger;
    if ( deleteDocFileEntryId === null || deleteDocfileElement === null || deleteDocfilefolderId === null) {
    	return;
    }
    deleteDocument(deleteDocFileEntryId,deleteDocfileElement,"",deleteDocfilefolderId,deleteDocumentName);
});
   
</script>

<%}else if(friendlyURL=="document-admin"){%>

<script>
let nhoUsers = [];

var deleteRowReference = null;
var deleteId = null;
/* var rejectFileEntryId=null; */
var rejectFolderId=null;

var deleteDocRowReference = null;
var deleteDocFileEntryId = null;
var deleteDocfilefolderId = null;

var checkInDocumentFileEntryId = null;
var checkInDocumentfilefolderId = null;
var checkInDocumentUploaderUserId = null;

var approveRowReference = null;
var approveId = null;
var approveFolderId = null;
/* var approveFileEntryId = null; */

var assignRowReference = null;
var assignId = null;
var assignFolderId = null;
/* var assignFileEntryId=null; */

var reuploadRowReference = null;
var reuploadId = null;
var reuploadFileEntryId=null;
var reuploadDocumentName=null;
var reuploadDocumentDescription=null;

var uploadRowReference = null;
var uploadfolderId = null;
var folderCreatorId = null;

var commnetFolderRowReference = null;
var commentfolderId = null;

var historyFolderRowReference = null;
var historyfolderId = null;


/* $(document).on("click", ".hidePopup", function () {
    $("#approveModal").modal("hide");
    $("#deleteModal").modal("hide");
    $("#assignModal").modal("hide");
});
 */
 
var table;
var documentsTable; 

/* $(document).ready(function () {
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
    
    table.on('draw', function () {
        var dropdowns = document.querySelectorAll('[data-bs-toggle="dropdown"]');
        dropdowns.forEach(function (el) {
            new bootstrap.Dropdown(el);
        });
    });

    // Hide first layout row if needed
    $(".data-table-box").find(".dt-layout-row").first().addClass("hide");

    // Fetch and populate assigned files
    fetchAssignedFiles(); 
}); */

$(document).ready(function () {
	debugger;
	getUsers();
    // Initialize DataTable once
    table = $('#assignedFoldersTable').DataTable({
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
    fetchAssignedFolders(); 
    
    documentsTable = $('#dataTable').DataTable({
        pageLength: 10,
        lengthChange: true,
        scrollY: '400px',
        scrollCollapse: true,
        columnDefs: [
            { targets: [0,1,2,3,4,5,6,7], orderable: true }
        ]
    });

    // Hide documents table div initially
    $('#documentsTableDiv').hide();
});

$(document).on('click', '.folder-link', function() {
    var folderId = $(this).data('folderid');
    $('#documentsTableDiv').show();
    documentsTable.clear().draw();
    fetchAssignedFiles(folderId);
});



function fetchAssignedFolders() {
	debugger;
	var currentUserId = <%= themeDisplay.getUserId() %>;
    $.ajax({
        type: "GET",
        url: "${fetchAssignedFoldersURL}",
        success: function (data) {
        	debugger;
            try {
                var parsedData = data;
                console.log(parsedData);

                table.clear();

                $.each(parsedData, function (index, folder) {
                    var sNo = index + 1;
                    var createDate = folder.createDate || "-";
                    var folderName = folder.folderName || "Not Available";
                    var fileType = folder.fileType || "Not Available";
                    var uploadedBy = folder.uploadedBy || "Not Available";
                    var uploadedDepartment = folder.uploadedDepartment || "Not Available";
                    var assignedTo = folder.assignedTo || "Not Available";
                    var approverName = folder.approverName || "Not Available";
                    var approverDepartment = folder.approverDepartment || "Not Available";
                    var status = folder.status || "Pending";

                    // Status badge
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

                 // Actions dropdown (three dots)
					var actions = '';
					actions += '<div class="dropdown">';
					actions += '<button class="btn btn-light btn-sm dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false" style="border:none;">';
					actions += '<i class="fas fa-ellipsis-v"></i>';
					actions += '</button>';
					
					actions += '<ul class="dropdown-menu">';
					
					actions += '<li><button class="dropdown-item" type="button" onclick="viewFolder(' 
					    + folder.folderId + ', \'' 
					    + folder.folderName.replace(/'/g, "\\'") + '\', ' 
					    + folder.creatorId + ', ' 
					    + folder.approverUserId + ')">' +
					    '<i class="fas fa-eye"></i> View</button></li>';



					if (status === "Pending") {
					// Option 1: Upload New Document
					actions += '<li><button class="dropdown-item" type="button" onclick="openUploadDialog(this,' + folder.folderId + ',' + folder.creatorId + ')">';
					actions += '<i class="fas fa-upload"></i> Upload Document</button></li>';
					}
					
                     if(currentUserId==folder.approverUserId){
					    actions += '<li><button class="dropdown-item" type="button" onclick="approveRow(this,' + folder.folderId +')">';
					    actions += '<i class="fas fa-check"></i> Approve</button></li>';
					    actions += '<li><button class="dropdown-item" type="button" onclick="deleteRow(this,' + folder.folderId + ')">';
					    actions += '<i class="fas fa-times"></i> Reject</button></li>';
						}
					
                     if(currentUserId!=folder.creatorId){
					// Option 2: Assign To
					actions += '<li><button class="dropdown-item" type="button" onclick="assignRow(this,' + folder.folderId + ')">';
					actions += '<i class="fas fa-share-alt"></i> Assign To</button></li>';
                     }
                     
                     actions += '<li><button class="dropdown-item" type="button" onclick="openFolderCommentModal(this,' + folder.folderId + ')">';
                     actions += '<i class="fas fa-comments"></i> Comments</button></li>';
                     
                     actions += '<li><button class="dropdown-item" type="button"  onclick="openFolderHistoryModal(this,' + folder.folderId + ')">';
 					 actions += '<i class="fas fa-history"></i> History</button></li>';

					
					actions += '</ul></div>'; // close dropdown

                    // Folder Name clickable
                   var folderLink = '<span class="folder-link" data-folderid="' + folder.folderId + '" ' +
                 'style="cursor:pointer; color:#0d6efd; text-decoration:underline;">' +
                 folder.folderName + '</span>';



                    table.row.add([
                        sNo,
                        createDate,
                        folderLink,
                        fileType,
                        uploadedBy,
                        uploadedDepartment,
                        assignedTo,
                        approverName,
                        approverDepartment,
                        statusBadge,
                        actions
                    ]).draw(false);
                });

            } catch (e) {
                console.error("Failed to process assigned folders", e);
            }
        },
        error: function (xhr, status, error) {
            console.error("Failed to fetch assigned folders", error);
        }
    });
}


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
                documentsTable.clear();

                $.each(parsedData, function (index, task) {
                    var sNo = task.sNo || index + 1;
                    var taskId = task.taskId || "-";
                    var createdDate = task.createdDate || "-";
                    var documentName = task.documentName || "Not Available";
                    var uploadedBy = task.uploadedBy || "Not Available";
                    var assignedBy = task.assignedBy || "Not Available";
                    var department = task.department || "Not Available";
                    var roles = task.roles || "Not Available";
                    var approverUserId = task.approverUserId || "Not Available";
                    var status = task.status || "Pending";

                    //  Status badge colors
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

	                //  Actions dropdown (three dots)
	                var actions = '';
					actions += '<div class="dropdown">';
					actions += '<button class="btn btn-light btn-sm dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false" style="border:none;">';
					actions += '<i class="fas fa-ellipsis-v"></i>';
					actions += '</button>';
					
					actions += '<ul class="dropdown-menu">';
					actions += '<li><button class="dropdown-item" type="button" onclick=\'showHistory(' + JSON.stringify(task.history) + ')\'>';
					actions += '<i class="fas fa-history"></i> History</button></li>';
					actions += '<li><button class="dropdown-item" type="button" onclick="window.open(\'' + task.previewUrl + '\', \'_blank\')">';
					actions += '<i class="fas fa-eye"></i> Preview</button></li>';
					if(task.uploaderUserId == currentUserId ){
					actions += '<li><button class="dropdown-item" type="button" onclick="editInOnlyOffice(' + task.fileEntryId + ')">';
					actions += '<i class="fas fa-edit"></i> Edit in OnlyOffice</button></li>';
					if(status === "Draft"){
					actions += '<li><button class="dropdown-item" type="button" onclick="checkInDocument(' + task.fileEntryId + ',' + task.filefolderId + ',' + task.uploaderUserId +')">';
					actions += '<i class="fas fa-check"></i> Check In</button></li>';
					}
					}

					
					// Add status-based options
					if (status === "Pending") {
						if(task.uploaderUserId == currentUserId ){
							actions += '<li><button class="dropdown-item text-danger" type="button" onclick="deleteDoc(this,' + task.fileEntryId + ',' + task.filefolderId +')">';
							actions += '<i class="fas fa-trash"></i> Delete Document</button></li>';
						}
						/* if(approverUserId == currentUserId){
					    actions += '<li><button class="dropdown-item" type="button" onclick="approveRow(this,' + task.taskId + ',' + task.fileEntryId + ')">';
					    actions += '<i class="fas fa-check"></i> Approve</button></li>';
					    actions += '<li><button class="dropdown-item" type="button" onclick="deleteRow(this,' + task.taskId + ',' + task.fileEntryId + ')">';
					    actions += '<i class="fas fa-times"></i> Reject</button></li>';
						} */
					  /*   actions += '<li><button class="dropdown-item" type="button" onclick="assignRow(this,' + task.taskId + ',' + task.fileEntryId + ')">';
					    actions += '<i class="fas fa-share-alt"></i> Assign To</button></li>'; */
					} else if (status === "Rejected") {
					    actions += '<li><button class="dropdown-item" type="button" onclick="openReuploadDialog(this,' +
					        task.taskId + ',' + task.fileEntryId + ',\'' +
					        task.documentName.replace(/'/g, "\\'") + '\',\'' +
					        task.documentDescription.replace(/'/g, "\\'") + '\')">';
					    actions += '<i class="fas fa-upload"></i> Re-upload</button></li>';
					}
					
					actions += '</ul></div>'; // close dropdown


                    var rowNode = documentsTable.row.add([
                        sNo,
                        taskId,
                        createdDate,
                        documentName,
                        uploadedBy,
                        department,
                        statusBadge,
                        actions
                    ]).draw(false).node();

                    if (status === "Approved") {
                        $(rowNode).addClass('approved-row');
                    }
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


/* function deleteRow(button, id, fileEntryId) {
    deleteId = id;
    rejectFileEntryId = fileEntryId;
    deleteRowReference = $(button).closest("tr");
    $('#deleteModal').modal('show');
} */
function deleteRow(button,folderId) {
	getDocumentInsideFolder(folderId);
    rejectFolderId = folderId;
    deleteRowReference = $(button).closest("tr");
    $('#deleteModal').modal('show');
}
function deleteDoc(button,fileEntryId,filefolderId) {
    deleteDocFileEntryId = fileEntryId;
    deleteDocfilefolderId = filefolderId;
    deleteDocRowReference = $(button).closest("tr");
    $('#deleteDocModal').modal('show');
}
function checkInDocument(fileEntryId,filefolderId,uploaderUserId) {
	debugger;
	checkInDocumentFileEntryId = fileEntryId;
	checkInDocumentfilefolderId = filefolderId;
	checkInDocumentUploaderUserId = uploaderUserId;
    $('#checkInDocumentModal').modal('show');
}
/* function approveRow(button, id,fileEntryId) {
	approveId = id;
	approveFileEntryId = fileEntryId;
	approveRowReference = $(button).closest("tr");
    $('#approveModal').modal('show');
} */
function approveRow(button,folderId) {
	approveFolderId = folderId;
	approveRowReference = $(button).closest("tr");
    $('#approveModal').modal('show');
}
/* function assignRow(button, id,fileEntryId) {
	assignId = id;
	assignFileEntryId = fileEntryId;
	assignRowReference = $(button).closest("tr");
    $('#assignModal').modal('show');
} */
function assignRow(button,folderId) {
	debugger;
	assignFolderId = folderId;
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
function openUploadDialog(button, folderId,creatorId) {
	debugger;
	uploadfolderId = folderId;
	folderCreatorId = creatorId;
	uploadRowReference = $(button).closest("tr");
	var modal = new bootstrap.Modal(document.getElementById('uploadDocumentModal'));
    modal.show();
}
function openFolderCommentModal(button, folderId) {
	debugger;
	getFileComments(folderId);
	commentfolderId = folderId;
	commnetFolderRowReference = $(button).closest("tr");
	var modal = new bootstrap.Modal(document.getElementById('folderCommentModal'));
    modal.show();
}
function openFolderHistoryModal(button, folderId) {
	debugger;
	getFileHistory(folderId);
	historyfolderId = folderId;
	historyFolderRowReference = $(button).closest("tr");
}


/* $(document).on("click", "#confirmDeleteButton", function () {
	let comment=$("#rejectionComment").val();
    if (deleteId === null || deleteRowReference === null || rejectFileEntryId === null || comment.trim() === '') {
    	$("#rejection-validation").removeClass("hide");
    	return;
    }
    $("#rejection-validation").addClass("hide");
    updateDocumentStatus(rejectFileEntryId,deleteId,"reject","",comment);
}); */
$(document).on("click", "#confirmDeleteButton", function () {
	let comment=$("#rejectionComment").val();
	let documentDropdown=$("#documentDropdown").val();
    if (deleteRowReference === null || rejectFolderId === null || comment.trim() === '' || documentDropdown.trim() === '') {
    	if(documentDropdown.trim() === ''){
    		$("#document-validation").removeClass("hide");
    	}else{
    		$("#document-validation").addClass("hide");
    	}
    	if(comment.trim() === ''){
    		$("#rejection-validation").removeClass("hide");
    	}else{
    		$("#rejection-validation").addClass("hide");
    	}
    	return;
    }
    updateDocumentStatus(documentDropdown,"","reject","",comment,rejectFolderId);
});
$(document).on("click", "#confirmDeleteDocButton", function () {
	debugger;
    if (deleteDocRowReference === null || deleteDocFileEntryId === null || deleteDocfilefolderId === null) {
    	return;
    }
    deleteDocument(deleteDocFileEntryId,"","MidWorkFlow",deleteDocfilefolderId);
});
$(document).on("click", "#saveCheckInBtn", function () {
	debugger;
	var versionType = $("input[name='versionType']:checked").val();
	var versionNotes = $("#versionNotes").val();
    if (checkInDocumentFileEntryId === null || checkInDocumentfilefolderId === null || checkInDocumentUploaderUserId==null) {
    	return;
    }
    saveCheckInBtn(checkInDocumentFileEntryId,checkInDocumentfilefolderId,versionType,versionNotes,checkInDocumentUploaderUserId);
});
$(document).on("click", "#confirmApproveButton", function () {
	debugger;
    if (approveRowReference === null || approveFolderId === null) return;
    updateDocumentStatus("","","approve","","",approveFolderId);
});
$(document).on("click", "#confirmAddCommentButton", function () {
	debugger;
    if (commnetFolderRowReference === null || commentfolderId === null) return;
    submitFileComment(commentfolderId);
});
$(document).on("click", "#confirmAssignButton", function () {
	let userId=$("#assignUserDropdown").val();
	let comment=$("#assignComment").val();
    if  (assignRowReference === null || userId === null || assignFolderId === null || comment.trim() === ''){
    	if(userId === null){
    		$("#user-validation").removeClass("hide");
    	}else{
    		$("#user-validation").addClass("hide");
    	}
    	if(comment.trim() === ''){
    		$("#assignComment-validation").removeClass("hide");
    	}else{
    		$("#assignComment-validation").addClass("hide");
    	}
    	return;
    }
    updateDocumentStatus("","","assign",userId,comment,assignFolderId);
});
$(document).on("click", "#confirmUploadButton", function () {
	debugger;
	let docName=$("#uploadDocumentName").val();
	let docDescription=$("#uplaodDocumentDescription").val();
	const input = document.getElementById("newUploadFile");
	const file = input.files[0];
    if (uploadfolderId === null || uploadRowReference === null || docDescription.trim() === '' || docName.trim() === '' || !file){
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
    uploadDocuments("newUploadFile",docName,docDescription,uploadfolderId,"MidWorkflow",folderCreatorId);
});
$(document).on("click", "#confirmReuploadButton", async function () {
	 var inputId="reuploadFile";
	 const input = document.getElementById(inputId);
	 const file = input.files[0];
    if (reuploadId === null || reuploadRowReference === null || reuploadDocumentName === null || reuploadFileEntryId === null || reuploadDocumentDescription === null || file === null)return;
    await reuploadDocumentFile(file, reuploadId, reuploadFileEntryId,reuploadDocumentName,reuploadDocumentDescription);
});

	
	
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
	
 $(document).on("change", "#departmentDropdown", function() {
        var orgId = $(this).val();
        populateUsers(orgId); 
    });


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

//upload a document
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
	  	  const currentUserId = <%=themeDisplay.getUserId()%>;
	  	    if (folderCreatorId) {
	  	    	debugger;
	  	        if (folderCreatorId === currentUserId) {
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

	    	          deleteDoc(docId,fileElement,result.documentFolderId,result.title);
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
    		 $('#deleteDocModal').modal('hide');
            console.log("Deleted document:", fileId);
            if(comment!="MidWorkFlow"){
            if (fileElement) fileElement.remove();
            const reviewGrid = document.querySelector('#step3 .review-grid');
            const reviewCards = reviewGrid.querySelectorAll('.review-item');
            reviewCards.forEach(card => {
                const btn = card.querySelector('.btn-download');
                if (btn && btn.dataset.id == fileId) {
                    card.remove();
                }
            });
            addFileHistory(filefolderId,"Document Deleted","","Delete","",deleteDocumentName);
           } if(comment=="MidWorkFlow"){
        	   debugger;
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


function submitFileComment(folderId){
	debugger;
	var newFolderComment=$("#newFolderComment").val();
	 $.ajax({
	        type: "POST",
	        url: "${submitFileCommentUrl}",
	        data: {
	            "<portlet:namespace/>newFolderComment": newFolderComment,
	            "<portlet:namespace/>folderId": folderId,
	        },
	        success: function(result) { 
	        	debugger;
	            if(result.status === "success") {
	                var comment = result.comment;
	                addFileHistory(folderId,"Comment","","Added Comment",newFolderComment);
	                var formattedDate = new Date(comment.dateCreate).toLocaleString('en-IN', {
	                    day: '2-digit',
	                    month: 'short',
	                    year: 'numeric',
	                    hour: '2-digit',
	                    minute: '2-digit',
	                    hour12: true
	                });
	                console.log(result);

	                Liferay.Util.openToast({message: "Comment Added successfully.", type: 'success'});
	                
	                $("#existingComments").find(".no-comments").remove();

	                $("#existingComments").append(
	                    '<div class="comment-card" style="border:1px solid #ddd; padding:10px; margin-bottom:10px; border-radius:5px; background-color:#f9f9f9;">' +
	                        '<div style="font-weight:bold; color:#333;">' + comment.creatorName + 
	                            '<span style="font-size:12px; color:#999; margin-left:10px;">' + formattedDate + '</span>' +
	                        '</div>' +
	                        '<div style="margin-top:5px; color:#555;">' + comment.commentText + '</div>' +
	                    '</div>'
	                );

	                $("#newFolderComment").val('');
	            } else {
	                Liferay.Util.openToast({message: "Failed to Add Comment. Please try again.", type: 'danger'});
	            }
	        },
	        error: function() {
	            Liferay.Util.openToast({message: "Error while submitting comment.", type: 'danger'});
	        }
	    });
	}
	
	function getFileComments(folderId) {
		debugger;
	    $.ajax({
	        type: "POST",
	        url: "${getFileCommentUrl}",
	        data: {
	            "<portlet:namespace/>folderId": folderId
	        },
	        success: function(result) { 
	            debugger;
	            console.log(result);

	            var response = typeof result === "string" ? JSON.parse(result) : result;
	            var comments = response.comment || [];

	            $("#existingComments").empty();

	            if (comments.length === 0) {
	                $("#existingComments").append(
	                    "<p class='no-comments' style='color: gray;'>No comments available.</p>"
	                );
	                return;
	            }

	            // Loop through each comment
	            comments.forEach(function(comment) {
	                var formattedDate = comment.dateCreate
	                    ? new Date(comment.dateCreate).toLocaleString('en-IN', {
	                        day: '2-digit',
	                        month: 'short',
	                        year: 'numeric',
	                        hour: '2-digit',
	                        minute: '2-digit',
	                        hour12: true
	                      })
	                    : "No date";

	                $("#existingComments").append(
	                    '<div class="comment-card" style="border:1px solid #ddd; padding:10px; margin-bottom:10px; border-radius:5px; background-color:#f9f9f9;">' +
	                        '<div style="font-weight:bold; color:#333;">' + comment.creatorName +
	                            '<span style="font-size:12px; color:#999; margin-left:10px;">' + formattedDate + '</span>' +
	                        '</div>' +
	                        '<div style="margin-top:5px; color:#555;">' + comment.commentText + '</div>' +
	                    '</div>'
	                );
	            });
	        },
	        error: function() {
	            Liferay.Util.openToast({
	                message: "Error while showing comment.",
	                type: 'danger'
	            });
	        }
	    });
	}
	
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

				// Clear previous data
				$("#folderInfoBody").empty();
				$("#folderLogsTable tbody").empty();

				if (result && result.history && result.history.length > 0) {
					var historyArray = result.history;
					var firstEntry = historyArray[0]; // First entry = created info
					var lastEntry = historyArray[historyArray.length - 1]; 

					// Folder Info Table
					var createdBy = firstEntry.createdByName ? firstEntry.createdByName : "N/A";
					var createdOn = formatDateTime(firstEntry.dateCreate);
					var status = lastEntry.statusAfterAction ? lastEntry.statusAfterAction : "N/A";
					var approvedBy = lastEntry.approvedBy ? lastEntry.approvedBy : "N/A";
					var approvedOn = formatDateTime(lastEntry.approvedOn);

					var folderInfoRow =
						"<tr>" +
						"<td>" + folderId + "</td>" +
						"<td>" + status + "</td>" +
						"<td>" + createdBy + "</td>" +
						"<td>" + createdOn + "</td>" +
						"<td>" + approvedOn + "</td>" +
						"<td>" + approvedBy + "</td>" +
						"</tr>";

					$("#folderInfoBody").append(folderInfoRow);

					// Folder Logs Table
					for (var i = 0; i < historyArray.length; i++) {
						var item = historyArray[i];
						var dateTime = formatDateTime(item.dateCreate);
						var action = item.actionType ? item.actionType : "-";
						var performedBy = item.performedByUserName ? item.performedByUserName : "-";
						var performedTo = item.performedToUserName ? item.performedToUserName : "-";
						var comment = item.comments ? item.comments : "-";
						var statusAfterAction = item.statusAfterAction ? item.statusAfterAction : "-";

						var logRow =
							"<tr>" +
							"<td>" + dateTime + "</td>" +
							"<td>" + action + "</td>" +
							"<td>" + performedBy + "</td>" +
							"<td>" + performedTo + "</td>" +
							"<td>" + comment + "</td>" +
							"<td>" + statusAfterAction + "</td>" +
							"</tr>";

						$("#folderLogsTable tbody").append(logRow);
					}
				} else {
					$("#folderInfoBody").append(
						"<tr><td colspan='4' class='text-center'>No File info available</td></tr>"
					);
					$("#folderLogsTable tbody").append(
						"<tr><td colspan='6' class='text-center'>No history found for this File</td></tr>"
					);
				}

				// Show modal
				$("#folderHistoryModal").modal("show");
			},
			error: function () {
				Liferay.Util.openToast({
					message: "Error fetching File history.",
					type: "danger"
				});
			}
		});
	}

	// Format DateTime
	function formatDateTime(dateStr) {
		if (!dateStr) return "-";
		var date = new Date(dateStr);
		return date.toLocaleString("en-IN", {
			day: "2-digit",
			month: "short",
			year: "numeric",
			hour: "2-digit",
			minute: "2-digit"
		});
	}

	function getDocumentInsideFolder(folderId){
		debugger;
		$.ajax({
			type: "POST",
			url: "${getDocumentInsideFolderUrl}",
			data: {
				"<portlet:namespace/>folderId": folderId
			},
			success: function (result) {
				debugger;
		    var dropdown = $("#documentDropdown");
            dropdown.empty(); 
            dropdown.append('<option value="">-- Select Document --</option>');

            if(result.documents && result.documents.length > 0){
                $.each(result.documents, function(index, doc){
                    dropdown.append('<option value="' + doc.fileEntryId + '">' + doc.title + '</option>');
                });
            } else {
                dropdown.append('<option value="">No documents found</option>');
            }

	    },
			error: function () {
			}
		});
	}
	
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

 let selectedIndex = -1; 

 $(document).on('keyup', '#newFolderComment', function (e) {
   const val = $(this).val();
   const cursorPos = this.selectionStart;

   // Handle arrow key navigation only when list visible
   const $suggestions = $("#userSuggestions");
   const items = $(".suggestion-item");

   if ($suggestions.is(":visible") && items.length > 0) {
     if (e.key === "ArrowDown") {
       e.preventDefault();
       selectedIndex = (selectedIndex + 1) % items.length;
       highlightItem(items);
       ensureVisible(items.eq(selectedIndex), $suggestions);
       return;
     } else if (e.key === "ArrowUp") {
       e.preventDefault();
       selectedIndex = (selectedIndex - 1 + items.length) % items.length;
       highlightItem(items);
       ensureVisible(items.eq(selectedIndex), $suggestions);
       return;
     } else if (e.key === "Enter" && selectedIndex >= 0) {
    	 debugger;
       e.preventDefault();
       e.stopPropagation();
       const name = items.eq(selectedIndex).text().trim();
       insertMention(name);
       return;
     }
   }

   // Detect @ mention
   const beforeCursor = val.substring(0, cursorPos);
   const match = beforeCursor.match(/@(\w*)$/);

   if (match) {
     const searchText = match[1].toLowerCase();
     showSuggestions(this, searchText);
   } else {
     $("#userSuggestions").hide();
     selectedIndex = -1;
   }
 });

 function showSuggestions(textarea, filterText) {
   const $textarea = $(textarea);
   const offset = $textarea.position();
   const height = $textarea.outerHeight();
   const $list = $("#userSuggestions");
   $list.empty();
   selectedIndex = -1;

   // Filter users dynamically
   const filtered = nhoUsers.filter(function (u) {
     return u.fullName.toLowerCase().startsWith(filterText);
   });

   if (filtered.length === 0) {
     $list.hide();
     return;
   }

   // Build suggestion list
   let listItems = "";
   filtered.forEach(function (u) {
     listItems +=
       "<li class='suggestion-item' style='padding:8px 12px; cursor:pointer; background:#fff; color:#000; transition:background-color 0.2s ease;'>" +
       "<i class='bi bi-person-circle me-2'></i>" + u.fullName +
       "</li>";
   });

   $list.append(listItems);

   // Position above textarea (like hover effect)
   $list.css({
     position: "absolute",
     background: "#fff",
     border: "1px solid #dee2e6",
     borderRadius: "0.375rem",
     padding: "0",
     listStyle: "none",
     zIndex: 99999,
     top: offset.top - 160, // position above textarea
     left: offset.left,
     width: $textarea.outerWidth(),
     boxShadow: "0 4px 12px rgba(0,0,0,0.15)",
     color: "#212529",
     fontSize: "14px",
     maxHeight: "150px",
     overflowY: "auto",
     display: "block"
   });

   // Hover effect
   $(".suggestion-item").hover(
     function () {
       $(".suggestion-item").removeClass("active-item").css("background-color", "#fff");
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
   const selected = items.eq(selectedIndex);
   selected.addClass("active-item").css("background-color", "#e9ecef");
 }

 // Scroll auto adjust when highlighted item goes out of view
 function ensureVisible($item, $container) {
   const itemTop = $item.position().top;
   const itemBottom = itemTop + $item.outerHeight();
   const containerScrollTop = $container.scrollTop();
   const containerHeight = $container.height();

   if (itemBottom > containerHeight) {
     $container.scrollTop(containerScrollTop + (itemBottom - containerHeight));
   } else if (itemTop < 0) {
     $container.scrollTop(containerScrollTop + itemTop);
   }
 }
 function insertMention(name) {
	  const textarea = $('#newFolderComment')[0];
	  const text = textarea.value;
	  let cursorPos = textarea.selectionStart;

	  if (text.charAt(cursorPos - 1) === "\n") {
	    textarea.value = text.slice(0, cursorPos - 1) + text.slice(cursorPos);
	    cursorPos = cursorPos - 1;
	  }

	  const before = textarea.value.substring(0, cursorPos);
	  const after = textarea.value.substring(cursorPos);
	  const newBefore = before.replace(/@(\w*)$/, name + " "); 
	  textarea.value = newBefore + after;

	  // Step 3 Hide suggestion list
	  $("#userSuggestions").hide();
	  selectedIndex = -1;
	  
	  textarea.focus();
	}


 // Click select
 $(document).on('click', '.suggestion-item', function () {
   const name = $(this).text().trim();
   insertMention(name);
 });

 // Hide list on outside click
 $(document).on('click', function (e) {
   if (!$(e.target).closest('#userSuggestions, #newFolderComment').length) {
     $('#userSuggestions').hide();
     selectedIndex = -1;
   }
 });
 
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

 function viewFolder(folderId, folderName,folderCreatorId,approverUserId,approverUserId) {
	    debugger;
	        // Store values secretly in sessionStorage
	        sessionStorage.setItem("folderId", folderId);
	        sessionStorage.setItem("folderName", folderName);
	        sessionStorage.setItem("folderCreatorId", folderCreatorId);
	        sessionStorage.setItem("approverUserId", approverUserId);
	        // Navigate without showing in URL
	        window.location.href = "/file-detail";
	}

</script>

