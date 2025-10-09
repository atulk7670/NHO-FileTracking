<%@page import="com.liferay.portal.kernel.dao.orm.QueryUtil"%>
<%@page import="com.liferay.portal.kernel.service.OrganizationLocalServiceUtil"%>
<%@page import="com.liferay.portal.kernel.model.Organization"%>
<%@ include file="/init.jsp" %>
<%@ include file="/js/common-js.jsp"%>
<!-- DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/2.2.2/css/dataTables.dataTables.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<!-- DataTables CDN -->
<script src="https://cdn.datatables.net/2.2.2/js/dataTables.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

 
<style>
.upload-container {
  display: flex;
  max-width: 1200px;
  margin: 20px auto 60px;
  border-radius: 24px;
  box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.15);
  font-family: "Inter", "Segoe UI", sans-serif;
  background: white;
  overflow: hidden;
  min-height: 700px;
}

.upload-left {
  flex: 1.2;
  background: linear-gradient(135deg, #0a1f44 0%, #1e3a8a 100%);
  padding: 50px 40px;
  color: white;
  display: flex;
  flex-direction: column;
  justify-content: center;
  position: relative;
  overflow: hidden;
}

.upload-left::before {
  content: '';
  position: absolute;
  top: -50%;
  right: -50%;
  width: 100%;
  height: 200%;
  background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0) 70%);
}

.left-content {
  position: relative;
  z-index: 2;
  text-align: center;
}

.logo-container {
  margin-bottom: 40px;
}

.logo {
  font-size: 28px;
  font-weight: 700;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  margin-bottom: 20px;
}

.logo i {
  background: rgba(255, 255, 255, 0.2);
  padding: 12px;
  border-radius: 12px;
}

.upload-left h3 {
  font-size: 32px;
  font-weight: 700;
  margin-bottom: 20px;
  line-height: 1.2;
}

.upload-left p {
  font-size: 16px;
  line-height: 1.6;
  opacity: 0.9;
  margin-bottom: 40px;
  max-width: 350px;
  margin-left: auto;
  margin-right: auto;
}

.features {
  display: flex;
  flex-direction: column;
  gap: 20px;
  margin-top: 30px;
}

.feature {
  display: flex;
  align-items: center;
  gap: 15px;
  padding: 15px;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 12px;
  backdrop-filter: blur(10px);
}

.feature i {
  font-size: 20px;
  background: rgba(255, 255, 255, 0.2);
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 10px;
}

.feature-text h4 {
  font-size: 16px;
  margin-bottom: 5px;
}

.feature-text p {
  font-size: 14px;
  opacity: 0.8;
  margin: 0;
}

.upload-right {
  flex: 1.2;
  padding: 50px 40px;
  background: #ffffff;
}

.form-header {
  text-align: center;
  margin-bottom: 40px;
}

.upload-right h2 {
  font-size: 32px;
  margin-bottom: 12px;
  font-weight: 700;
  color: #0a1f44;
}

.upload-right p.subtitle {
  text-align: center;
  color: #64748b;
  margin-bottom: 40px;
  font-size: 16px;
}

.form-group {
  margin-bottom: 25px;
}

.upload-right label {
  display: block;
  margin-bottom: 10px;
  font-size: 14px;
  font-weight: 600;
  color: #0a1f44;
}

.upload-right input[type="text"],
.upload-right textarea {
  width: 100%;
  padding: 16px 20px;
  border-radius: 12px;
  border: 2px solid #e2e8f0;
  background: #f8fafc;
  font-size: 16px;
  outline: none;
  transition: all 0.3s ease;
  font-family: inherit;
}

.upload-right input[type="text"]:focus,
.upload-right textarea:focus {
  border-color: #3b82f6;
  background: white;
  box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
}

.upload-right textarea {
  resize: none;
  min-height: 120px;
}

.file-upload-area {
  width: 100%;
  padding: 40px 30px;
  border: 2px dashed #cbd5e1;
  border-radius: 16px;
  background: #f8fafc;
  cursor: pointer;
  transition: all 0.3s ease;
  text-align: center;
  position: relative;
}

.file-upload-area:hover {
  border-color: #3b82f6;
  background: #f0f9ff;
}

.file-upload-area i {
  font-size: 48px;
  color: #64748b;
  margin-bottom: 15px;
}

.file-upload-text {
  font-size: 18px;
  font-weight: 600;
  color: #0a1f44;
  margin-bottom: 10px;
}

.file-upload-text span {
  color: #3b82f6;
  text-decoration: underline;
}

.file-hint {
  font-size: 14px;
  color: #64748b;
}

.upload-right button {
  margin-top: 25px;
  width: 100%;
  padding: 18px;
  border-radius: 14px;
  border: none;
  background: linear-gradient(135deg, #0a1f44 0%, #1e3a8a 100%);
  color: #fff;
  font-weight: 600;
  cursor: pointer;
  font-size: 16px;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
}

.upload-right button:hover {
  background: linear-gradient(135deg, #1e3a8a 0%, #0a1f44 100%);
  transform: translateY(-2px);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

 .upload-right input[type="file"]:hover {
  border-color: #3b82f6;
  background: #f0f9ff;
}

.upload-right input[type="file"]::file-selector-button {
  background: linear-gradient(135deg, #0a1f44 0%, #1e3a8a 100%);
  color: white;
  padding: 12px 28px;
  border: none;
  border-radius: 10px;
  font-weight: 600;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.3s ease;
  margin-right: 15px;
}

.upload-right input[type="file"]::file-selector-button:hover {
  background: linear-gradient(135deg, #1e3a8a 0%, #0a1f44 100%);
  transform: translateY(-1px);
}

/* Responsive Design */
@media (max-width: 900px) {
  .upload-container {
    flex-direction: column;
  }
  
  .upload-left, .upload-right {
    width: 100%;
  }
  
  .upload-left {
    padding: 40px 30px;
  }
}

@media (max-width: 480px) {
  .upload-left, .upload-right {
    padding: 30px 20px;
  }
  
  .upload-left h3 {
    font-size: 26px;
  }
  
  .upload-right h2 {
    font-size: 26px;
  }
}
@media (max-width: 768px) {
  .upload-container {
    flex-direction: column;
    margin: 20px;
  }
  
  .upload-left,
  .upload-right {
    width: 100%;
    padding: 40px 30px;
  }
  
  .upload-right h2 {
    font-size: 28px;
  }
  
  .upload-left img {
    width: 140px;
  }
}

/* ---------------------------------------------------------- modal and datatable css ------------------------------------------------------------ */
.dt-actions {
    display: flex;
    gap:8px;
}
.badge{
 font-size:14px;
} 

.dt-action-btn {
    border: none;
    background: transparent;
    cursor: pointer;
    transition: all 0.2s ease;
    text-wrap-mode: nowrap;
    border-radius: 6px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap:8px;
}

.dt-action-btn i {
    font-size: 18px;
    transition: inherit;
}

.dt-action-btn.approve {
    background: #dcfce7;
    color: #16a34a;
}

.dt-action-btn.approve i {
    color: #16a34a;
}

.dt-action-btn.reject {
    background: #fee2e2;
    color: #dc2626;
}

.dt-action-btn.reject i {
    color: #dc2626;
}

.dt-action-btn.assign {
    background: #dbeafe;
    color: #1d4ed8;
}

.dt-action-btn.assign i {
    color: #1d4ed8;
}
.history-btn {
 background: none !important;
  border: none !important;
  color: #000;
  display: flex;
  align-items: center;
  gap: 6px;
  cursor: pointer;
  font-weight:normal;
}
.history-btn:hover,
.history-btn:focus,
.history-btn:active {
  background: none !important;
  box-shadow: none !important;
  color: #0a58ca;
}
.history-btn .material-symbols-outlined {
  font-size: 18px;
  vertical-align: middle;
}


.dms-container {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  max-width:1366px;
  margin: 10px auto 60px;
}

.dms-container .user-table {
  border-radius: 8px;
  overflow: hidden;
  background: #fff;
}

.dms-container .data-table-box {
  background: #fff;
  border: 1px solid #dee2e6;
  border-radius: 10px;
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
  padding: 12px;
  overflow: visible;
}

.dms-container .data-table-box .dt-scroll-body{
  overflow: visible !important;
  max-height: fit-content !important;
}

.dms-container .data-table-box table {
  width: 100%;
  border-collapse: separate;
  border-spacing: 0;
}

.dms-container .data-table-box thead th {
  background-color: #1a4f72;
  color: white;
  font-weight: 600;
  padding: 14px 12px;
  border: none;
  font-size: 14px;
  position: relative;
  white-space: nowrap;
}

.dms-container .data-table-box tbody td {
  padding: 12px;
  border-bottom: 1px solid #e9ecef;
  vertical-align: middle;
  text-align: left;
}

.dms-container .data-table-box tbody tr {
  transition: all 0.2s ease;
}
.dms-container .data-table-box .dropdown-menu{
     min-width: 155px;
}
.dms-container .data-table-box .dropdown-item{
     display: flex;
    align-items: center;
    gap: 7px;
}
.dms-container .data-table-box tbody tr:hover {
  background-color: #f8f9fa;
  box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
}
.dt-container .dt-paging .dt-paging-button.current{
 border-radius: 10px;
}

.dms-container #historyTable {
  border-radius: 6px;
  overflow: hidden;
  box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
}

.dms-container #historyTable thead th {
  background-color: #1a4f72;
  color: white;
  border: none;
  padding: 12px;
}
#historyModal .table-bordered thead th, .table-bordered thead td{
 font-size:15px;
 font-weight:700;
}
#historyModal .table-striped thead th, .table-bordered thead td{
 font-size:15px;
 font-weight:700;
}
.dms-container #historyTable tbody td {
  padding: 10px 12px;
  border-bottom: 1px solid #e9ecef;
}

/* Modal Styles - HydroBharat Theme */
.modal-content {
    border-radius: 12px;
    border: none;
    box-shadow: 0 10px 30px rgba(0, 102, 204, 0.1);
}

.modal-header {
    background-color: #1a4f72;
    border-bottom: 1px solid #d1e7ff;
    padding: 20px 24px;
    border-radius: 12px 12px 0 0;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.modal-header .modal-logo {
    height: 55px;
}

.modal-header .close {
    background: none;
    border: none;
    font-size: 28px;
    color: #2c3e50;
    opacity: 0.7;
    transition: all 0.2s;
    padding: 0;
    width: 32px;
    height: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
}

.modal-header .close:hover {
    opacity: 1;
    background-color: rgba(0, 0, 0, 0.05);
    color: #0066cc;
}

.modal-title {
    font-size: 22px;
    font-weight: 600;
    color: #fff;
    margin: 0;
}

.modal-body {
    padding: 24px;
}

.modal-description {
    color: #666;
    margin-bottom: 20px;
    line-height: 1.5;
}

.modal-footer {
    border-top: 1px solid #e9ecef;
    padding: 20px 24px;
    border-radius: 0 0 12px 12px;
    gap: 12px;
}

/* Form Styles */
.form-group {
    margin-bottom: 20px;
}

.form-label {
    font-weight: 500;
    color: #2c3e50;
    margin-bottom: 8px;
    display: block;
}

.form-control {
    border-radius: 8px;
    border: 1px solid #e0e0e0;
    font-size: 16px;
    transition: all 0.2s;
}

.form-control:focus {
    border-color: #0066cc;
    box-shadow: 0 0 0 3px rgba(0, 102, 204, 0.1);
}

textarea.form-control {
    min-height: 100px;
    resize: vertical;
}

/* Button Styles */

.close-btn {
    background-color: #f8f9fa;
    color: #6c757d;
}

.close-btn:hover {
    background-color: #e9ecef;
    color: #495057;
}

.update-btn {
    background-color: #1a4f72;
    color: white;
}

.update-btn:hover {
    background-color: #1a4f72;
}

.btn-success {
    background-color: #00a859;
    color: white;
}

.btn-success:hover {
    background-color: #008e4d;
}

.btn-danger {
    background-color: #e74c3c;
    color: white;
}

.btn-danger:hover {
    background-color: #c0392b;
}

.btn-warning {
    background-color: #1a4f72;
    color: white;
}

.btn-warning:hover {
    background-color: #e67e22;
}
.modal-header .close {
  background: none;
  border: none;
  font-size: 28px;
  color: #fff;
  opacity: 0.9;
  cursor: pointer;
  transition: 0.2s;
}

.modal-header .close:hover {
  opacity: 1;
  color: #f8d7da;
}

/*Button disable css */
#upload-btn:disabled {
    background: #9ca3af;
    cursor: not-allowed;
    transform: none;
    box-shadow: none;
}

/*error message shown--field validation*/

 .error-text {
    color: #dc2626;
    font-size: 13px;
    margin-top: 6px;
    display: block;
    font-weight: 500;
}

/* History Table */
.table {
    width: 100%;
    margin-bottom: 0;
}

.table th {
    background-color: #e6f2ff;
    border-bottom: 2px solid #d1e7ff;
    font-weight: 600;
    color: #2c3e50;
    padding: 12px 16px;
}

.table td {
    padding: 12px 16px;
    border-bottom: 1px solid #e9ecef;
}

.table tbody tr:hover {
    background-color: rgba(0, 102, 204, 0.03);
}

/* Responsive */
@media (max-width: 768px) {
    .modal-dialog {
        margin: 20px;
    }
    
    .modal-footer {
        flex-direction: column;
    }
    
    .modal-footer .btn {
        width: 100%;
        margin: 5px 0;
    }
}

</style>
<% if(friendlyURL=="document-workflow") { %>
<div class="upload-container">
  <div class="upload-left">
    <div class="left-content">
      <div class="logo-container">
        <div class="logo">
          <i class="fas fa-file-contract"></i>
          DocFlow
        </div>
      </div>
      <h3>Streamline Your Document Workflow</h3>
      <p>Upload, organize, and manage your documents with our intuitive workflow system designed for productivity.</p>
      
      <div class="features">
        <div class="feature">
          <i class="fas fa-shield-alt"></i>
          <div class="feature-text">
            <h4>Secure Storage</h4>
            <p>Your documents are encrypted and securely stored</p>
          </div>
        </div>
        <div class="feature">
          <i class="fas fa-bolt"></i>
          <div class="feature-text">
            <h4>Fast Processing</h4>
            <p>Quick upload and processing of all your files</p>
          </div>
        </div>
        <div class="feature">
          <i class="fas fa-sync-alt"></i>
          <div class="feature-text">
            <h4>Automated Workflow</h4>
            <p>Documents are automatically routed to the right teams</p>
          </div>
        </div>
      </div>
    </div>
  </div>
  
  <div class="upload-right">
    <div class="form-header">
      <h2>Upload Document</h2>
      <p class="subtitle">Add your document to the workflow system</p>
    </div>
    
    <form id="uploadForm" onsubmit="return handleUpload(event)">
      <div class="form-group">
        <label for="document-name">Document Name</label>
        <input type="text" id="document-name" placeholder="Enter document name" required>
      </div>
      
      <div class="form-group">
        <label for="document-description">Description</label>
        <textarea id="document-description" placeholder="Add a brief description of your document" required></textarea>
      </div>
      
      <div class="form-group">
        <label for="document-file">Select Document</label>
        <div class="file-upload-area">
          <i class="fas fa-cloud-upload-alt"></i>
          <div class="file-upload-text">Drag & drop files</div>
          <p class="file-hint">Supports: PDF, DOC, DOCX, TXT</p>
          <input type="file" id="document-file" required>
        </div>
      </div>
      
      <button id="upload-btn" type="submit">
        <span>Upload Document</span>
        <i class="fas fa-arrow-up"></i>
      </button>
    </form>
  </div>
</div>
<% } else if(friendlyURL=="document-admin") { %>

<div class="container-fluid dms-container">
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
     <!-- <th>History</th>
          <th>Preview</th> -->
          <th>Actions</th>
        </tr>
      </thead>
      <tbody id="dataTableList">
      </tbody>
    </table>
  </div>
</div>

<!-- Delete Modal -->
<div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteUserModalLabel" aria-hidden="true" style="display:none;">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <img src="/documents/d/guest/nho-logo-1" alt="Logo" class="modal-logo" height="55">
        <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
 <span><i class="fas fa-xmark"></i></span>
</button>


      </div>
      <div class="modal-body">
        <h3 class="modal-title">Confirm Rejection</h3>
        <p class="modal-description">Are you sure you want to reject this document?</p>

        <!-- Comment Textarea -->
        <div class="form-group">
          <label for="rejectionComment" class="form-label">Reason for Rejection</label>
          <textarea id="rejectionComment" class="form-control" rows="3" placeholder="Enter rejection comment..."></textarea>
           <span id="rejection-validation" class="hide error-text">Rejection comment is required</span>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn close-btn" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-danger" id="confirmDeleteButton">Reject</button>
      </div>
    </div>
  </div>
</div>

<!-- Approve Modal -->
<div class="modal fade" id="approveModal" tabindex="-1" aria-labelledby="approveUserModalLabel" aria-hidden="true" style="display:none;">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <img src="/documents/d/guest/nho-logo-1" alt="Logo" class="modal-logo" height="55">
       <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
 <span><i class="fas fa-xmark"></i></span>
</button>

      </div>
      <div class="modal-body">
        <h3 class="modal-title">Confirm Approval</h3>
        <p class="modal-description">Are you sure you want to approve this document?</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn close-btn" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-success" id="confirmApproveButton">Approve</button>
      </div>
    </div>
  </div>
</div>

<!-- Assign Modal -->

<div class="modal fade" id="assignModal" tabindex="-1" aria-labelledby="assignUserModalLabel" aria-hidden="true" style="display: none;">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
			<img src="/documents/d/guest/nho-logo-1" alt="Logo" class="modal-logo" height="55">
        <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
         <span><i class="fas fa-xmark"></i></span>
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


      </div>
        <div class="form-group">
          <label for="assignUserDropdown" class="form-label">User:</label>
          <select id="assignUserDropdown" class="form-control"></select>
           <span id="user-validation" class="hide error-text">User cannot be empty</span>
        </div>

        <!-- Comment Textarea -->
        <div class="form-group">
          <label for="assignComment" class="form-label">Comment:</label>
          <textarea id="assignComment" class="form-control" rows="3" placeholder="Enter your comment..."></textarea>
           <span id="assignComment-validation" class="hide error-text">Assign Comment cannot be empty.</span>
        </div>
      </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn close-btn" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-warning" id="confirmAssignButton">Assign</button>
      </div>
    </div>
  </div>
</div>

<!-- History Modal -->
<div class="modal fade" id="historyModal" tabindex="-1" aria-labelledby="historyModalLabel" aria-hidden="true" style="display:none;">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="historyModalLabel">Workflow History</h5>
        <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
 <span><i class="fas fa-xmark"></i></span>
</button>
      </div>
      <div class="modal-body">

        <!-- Task Info Table -->
        <table class="table table-bordered">
          <thead>
            <tr>
              <th>Task ID</th>
              <th>Uploaded By</th>
              <th>Completed On</th>
            </tr>
          </thead>
          <tbody id="taskInfoBody"></tbody>
        </table>

        <!-- Logs Table -->
        <br>
        <h6>History</h6>
        <table class="table table-striped" id="logsTable">
          <thead>
            <tr>
              <th>Date & Time</th>
              <th>Action</th>
              <th>Previous Assignee</th>
              <th>New Assignee</th>
              <th>Comment</th>
            </tr>
          </thead>
          <tbody></tbody>
        </table>

      </div>
    </div>
  </div>
</div>

<!-- Re-upload Modal -->
<div class="modal fade" id="reuploadModal" tabindex="-1" aria-labelledby="reuploadModalLabel" aria-hidden="true" style="display:none;">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <img src="/documents/d/guest/nho-logo-1" alt="Logo" class="modal-logo" height="55">
        <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <h3 class="modal-title">Please choose a file to re-upload</h3>
        <p class="modal-description">Select the file you want to re-upload below.</p>
        <input type="file" id="reuploadFile" class="form-control" />
      </div>
      <div class="modal-footer">
        <button type="button" class="btn close-btn" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-success" id="confirmReuploadButton">Upload</button>
      </div>
    </div>
  </div>
</div>



<%} %>




