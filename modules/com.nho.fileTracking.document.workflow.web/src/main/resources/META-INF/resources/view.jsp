<%@page import="com.liferay.portal.kernel.dao.orm.QueryUtil"%>
<%@page import="com.liferay.portal.kernel.service.OrganizationLocalServiceUtil"%>
<%@page import="com.liferay.portal.kernel.model.Organization"%>
<%@ include file="/init.jsp" %>
<%@ include file="/js/common-js.jsp"%>
<!-- DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/2.2.2/css/dataTables.dataTables.css">
<!-- DataTables CDN -->
<script src="https://cdn.datatables.net/2.2.2/js/dataTables.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
 


<style>
#customUploadForm {
  max-width: 420px;
  margin: 40px auto;
  padding: 25px;
  background: linear-gradient(135deg, #7c3aed, #06b6d4);
  border-radius: 16px;
  box-shadow: 0 10px 30px rgba(0,0,0,0.25);
  color: #fff;
  font-family: "Segoe UI", sans-serif;
  position: relative;
}

#customUploadForm input[type="file"] {
  display: block;
  width: 100%;
  padding: 30px;
  border: 2px dashed rgba(255, 255, 255, 0.7);
  border-radius: 12px;
  background: rgba(255,255,255,0.08);
  cursor: pointer;
}

#customUploadForm button {
  margin-top: 20px;
  width: 100%;
  padding: 14px;
  border-radius: 12px;
  border: none;
  background: linear-gradient(90deg, #ff00cc, #3333ff);
  color: #fff;
  font-weight: bold;
  cursor: pointer;
}

.approved-row {
    background-color: #f0f0f0;
    color: #888;
}


</style>

<%if(friendlyURL=="document-workflow") {%>
<form id="customUploadForm" enctype="multipart/form-data">
  <h2>Upload Your File</h2>
  <label for="fileUpload">Drag & drop or choose a document</label>
  <input type="file" id="fileUpload" name="document" accept=".pdf,.doc,.docx,.txt" required>
  <button type="button" onclick="uploadDocuments('fileUpload')">Upload</button>
</form>
<%}else if(friendlyURL=="document-admin"){%>

<div class="container-fluid">
			<div class="user-table data-table-box">
				<table id="dataTable" class="dt-table display">
			        <thead>
			         <tr>
						<th>S.No</th>
						<th>Task Id</th>
						<th>Created Date</th>
						<th>Document Name</th>
						<th>Uploaded By</th>
						<th>Assigned To</th>
						<th>Department</th>
						<th>Roles</th>
						<th>Status</th>
						<!-- <th>Comments</th> -->
						<th>History</th>
						<th>Preview</th>
						<th>Actions</th>
					</tr>
			        </thead>
			        <tbody id="dataTableList">
						<!-- Dynamic content goes here -->
					</tbody>
			    </table>
			</div>
		</div>
		
		
				<!-- Delete modal -->
<div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteUserModalLabel" aria-hidden="true" style="display: none;">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<img src="<%=themeDisplay.getCompanyLogo() %>" alt="Logo" height="48" width="120">
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<div class="form-content">
					<div class="row">
						<div class="col-md-12">
							 <h3>Confirm Rejection</h3>
						</div>
						<div class="col-md-12">
							 <p>Are you sure you want to reject this document?</p>
						</div>

						<!-- Comment Textarea -->
						<div class="col-md-12 mt-3">
							<label for="rejectionComment">Reason for Rejection</label>
							<textarea id="rejectionComment" class="form-control" rows="3" placeholder="Enter rejection comment..."></textarea>
						</div>

					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn close-btn hidePopup" data-bs-dismiss="modal">Cancel</button>
				<button type="button" class="btn update-btn hidePopup" id="confirmDeleteButton">Reject</button>
			</div>
		</div>
	</div>
</div>


		<!-- Approve modal -->
<div class="modal fade" id="approveModal" tabindex="-1" aria-labelledby="approveUserModalLabel" aria-hidden="true" style="display: none;">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<img src="<%=themeDisplay.getCompanyLogo() %>" alt="Logo" height="48" width="120">
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<div class="form-content">
					<div class="row">
						<div class="col-md-12">
							 <h3>Confirm approval</h3>
						</div>
						<div class="col-md-12">
							 <p>Are you sure you want to approve this document?</p>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn close-btn hidePopup" data-bs-dismiss="modal">Cancel</button>
				<button type="button" class="btn update-btn hidePopup" id="confirmApproveButton">Approve</button>
			</div>
		</div>
	</div>
</div>

<!-- Assign Modal -->

<div class="modal fade" id="assignModal" tabindex="-1" aria-labelledby="assignUserModalLabel" aria-hidden="true" style="display: none;">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<img src="<%=themeDisplay.getCompanyLogo() %>" alt="Logo" height="48" width="120">
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<div class="form-content">
					<div class="row">
						<div class="col-md-12">
							 <h3>Assign Task</h3>
						</div>
						<div class="col-md-12">
							 <p>Select a department and user to assign this document:</p>
						</div>

						<!-- Department Dropdown -->
						<div class="col-md-12 mt-3">
						    <label for="departmentDropdown">Department:</label>
						    <select id="departmentDropdown" class="form-control">
						        <option value="">-- Select Department --</option>
						        <%
						            // Sabhi organizations fetch kar lo
						            java.util.List<Organization> allOrgs =
						                OrganizationLocalServiceUtil.getOrganizations(QueryUtil.ALL_POS, QueryUtil.ALL_POS);
						
						            for (Organization org : allOrgs) {
						        %>
						            <option value="<%= org.getOrganizationId() %>"><%= org.getName() %></option>
						        <%
						            }
						        %>
						    </select>
						</div>


						<!-- User Dropdown (depends on department) -->
						<div class="col-md-12 mt-3">
							<label for="assignUserDropdown">User:</label>
							<select id="assignUserDropdown" class="form-control">
							</select>
						</div>

						<!-- Comment Textarea -->
						<div class="col-md-12 mt-3">
							<label for="assignComment">Comment:</label>
							<textarea id="assignComment" class="form-control" rows="3" placeholder="Enter your comment..."></textarea>
						</div>

					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn close-btn hidePopup" data-bs-dismiss="modal">Cancel</button>
				<button type="button" class="btn update-btn hidePopup" id="confirmAssignButton">Assign</button>
			</div>
		</div>
	</div>
</div>

<!-- History Modal -->
<div class="modal fade" id="historyModal" tabindex="-1" role="dialog" aria-labelledby="historyModalLabel" aria-hidden="true" style="display: none;">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="historyModalLabel">Workflow History</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
        <table class="table table-bordered" id="historyTable">
          <thead>
            <tr>
              <th>Task ID</th>
              <th>Uploaded By</th>
              <th>Completed On</th>
              <th>Assignees</th>
              <th>Logs</th>
            </tr>
          </thead>
          <tbody></tbody>
        </table>
      </div>
    </div>
  </div>
</div>


<%} %>



