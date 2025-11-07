<%@page import="com.liferay.portal.kernel.dao.orm.QueryUtil"%>
<%@page import="com.liferay.portal.kernel.service.OrganizationLocalServiceUtil"%>
<%@page import="com.liferay.portal.kernel.model.Organization"%>
<% if(friendlyURL=="files") { %>
<portlet:resourceURL var="fetchAssignedFoldersURL" id="fetch/assigned/folders"></portlet:resourceURL>
<style>
    /* DataTable Container */
    .documents-data-table-container {
        background: #fff;
        border-radius: 16px;
        box-shadow: 0 4px 20px rgba(29, 0, 147, 0.08);
        border: 1px solid #e3ddff;
        overflow: hidden;
        margin-bottom: 25px;
    }
    .documents-data-table-container .dataTables_wrapper{
        margin-top: 12px;
    }

    .documents-table-header {
        background: linear-gradient(135deg, #1d0093 0%, #2a00b8 100%);
        color: white;
        padding: 20px 25px;
        border-bottom: none;
    }

    .documents-table-header h3 {
        margin: 0;
        font-weight: 700;
        font-size: 1.5rem;
    }

    .documents-table-header i {
        color: #ffba00;
        margin-right: 10px;
    }

    /* DataTables Custom Styling */
    #documentsDataTable {
        border: none;
        margin: 0;
    }

    #documentsDataTable thead th {
        background: linear-gradient(135deg, #f8f9ff 0%, #f0ebff 100%);
        color: #1d0093;
        font-weight: 700;
        font-size: 0.9rem;
        text-transform: capitalize;
        letter-spacing: 0.5px;
        border: none;
        padding: 18px 15px;
        border-bottom: 2px solid #e3ddff;
    }

    #documentsDataTable tbody td {
        padding: 16px 15px;
        border-bottom: 1px solid #f8f9fa;
        vertical-align: middle;
        color: #333;
        font-size: 0.9rem;
    }

    #documentsDataTable tbody tr {
        transition: all 0.3s ease;
    }

    #documentsDataTable tbody tr:hover {
        background-color: #f5f2ff;
        transform: translateY(-1px);
        box-shadow: 0 2px 8px rgba(29, 0, 147, 0.1);
    }

    /* Status Badges */
    .documents-status-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 8px 14px;
        border-radius: 20px;
        font-size: 0.75rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .documents-status-pending {
        background: #fff3cd;
        color: #856404;
        border: 1px solid #ffeaa7;
    }

    .documents-status-approved {
        background: #d4edda;
        color: #155724;
        border: 1px solid #c3e6cb;
    }

    .documents-status-rejected {
        background: #f8d7da;
        color: #721c24;
        border: 1px solid #f5c6cb;
    }

    .documents-status-in-progress {
        background: #e3ddff;
        color: #1d0093;
        border: 1px solid #d6cfff;
    }

    .documents-status-completed {
        background: #d1ecf1;
        color: #0c5460;
        border: 1px solid #bee5eb;
    }

    /* Action Buttons */
    .documents-action-buttons {
        display: flex;
        gap: 10px;
        justify-content: center;
    }

    .documents-btn-action {
        width: 36px;
        height: 36px;
        border: none;
        border-radius: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.3s ease;
        font-size: 0.9rem;
        box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    }

    .documents-btn-approve {
        background: linear-gradient(135deg, #28a745, #20c997);
        color: white;
    }

    .documents-btn-approve:hover {
        background: linear-gradient(135deg, #218838, #1e9e7f);
        transform: scale(1.1);
        box-shadow: 0 4px 12px rgba(40, 167, 69, 0.3);
    }

    .documents-btn-reject {
        background: linear-gradient(135deg, #dc3545, #e83e8c);
        color: white;
    }

    .documents-btn-reject:hover {
        background: linear-gradient(135deg, #c82333, #d91a7a);
        transform: scale(1.1);
        box-shadow: 0 4px 12px rgba(220, 53, 69, 0.3);
    }

    .documents-btn-view {
        background: linear-gradient(135deg, #1d0093, #2a00b8);
        color: white;
    }

    .documents-btn-view:hover {
        background: linear-gradient(135deg, #160075, #1d0093);
        transform: scale(1.1);
        box-shadow: 0 4px 12px rgba(29, 0, 147, 0.3);
    }

    /* File Type Icons */
    .documents-file-type-icon {
        width: 40px;
        height: 40px;
        border-radius: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin-right: 12px;
        font-size: 1rem;
        box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    }

    .documents-file-pdf {
        background: #ffebee;
        color: #f44336;
    }

    .documents-file-doc {
        background: #e3f2fd;
        color: #2196f3;
    }

    .documents-file-xls {
        background: #e8f5e8;
        color: #4caf50;
    }

    .documents-file-img {
        background: #f3e5f5;
        color: #9c27b0;
    }

    /* DataTables Controls */
    .documents-table-controls {
        padding: 20px 25px;
        background: #f8f9ff;
        border-top: 1px solid #e3ddff;
    }

    .documents-dataTables_length select,
    .documents-dataTables_filter input {
        border: 2px solid #e3ddff;
        border-radius: 10px;
        padding: 10px 15px;
        color: #1d0093;
        font-weight: 500;
        font-size: 0.9rem;
        background: white;
        transition: all 0.3s ease;
    }

    .documents-dataTables_length select:focus,
    .documents-dataTables_filter input:focus {
        border-color: #1d0093;
        box-shadow: 0 0 0 3px rgba(29, 0, 147, 0.1);
        outline: none;
    }

    .documents-dataTables_length label,
    .documents-dataTables_filter label {
        color: #1d0093;
        font-weight: 600;
        font-size: 0.9rem;
        margin-bottom: 0;
    }

    /* Pagination Styling */
    .documents-pagination .page-link {
        border: 2px solid #e3ddff;
        background: white;
        color: #1d0093;
        border-radius: 10px;
        margin: 0 4px;
        padding: 10px 16px;
        font-weight: 600;
        transition: all 0.3s ease;
        font-size: 0.85rem;
        min-width: 45px;
        text-align: center;
    }

    .documents-pagination .page-link:hover {
        background: linear-gradient(135deg, #1d0093, #2a00b8);
        color: white;
        border-color: #1d0093;
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(29, 0, 147, 0.2);
    }

    .documents-pagination .page-item.active .page-link {
        background: linear-gradient(135deg, #1d0093, #2a00b8);
        color: white;
        border-color: #1d0093;
        box-shadow: 0 4px 12px rgba(29, 0, 147, 0.3);
    }

    .documents-pagination .page-item.disabled .page-link {
        background: #f8f9fa;
        color: #adb5bd;
        border-color: #e9ecef;
    }

    /* Custom Modal Styling */
    .documents-modal-confirm .modal-content {
        border: none;
        border-radius: 16px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        overflow: hidden;
    }

    .documents-modal-confirm .modal-header {
        background: linear-gradient(135deg, #1d0093 0%, #2a00b8 100%);
        color: white;
        border-bottom: none;
        padding: 25px 30px;
    }

    .documents-modal-confirm .modal-title {
        color: white;
        font-weight: 700;
        font-size: 1.3rem;
    }

    .documents-modal-confirm .modal-body {
        padding: 30px;
        text-align: center;
    }

    .documents-modal-confirm .modal-footer {
        border-top: 1px solid #e3ddff;
        padding: 25px 30px;
        background: #f8f9ff;
    }

    .documents-modal-icon {
        font-size: 4rem;
        margin-bottom: 20px;
    }

    .documents-modal-approve .documents-modal-icon {
        color: #28a745;
    }

    .documents-modal-reject .documents-modal-icon {
        color: #dc3545;
    }

    .documents-modal-document-info {
        background: #f8f9ff;
        border-radius: 10px;
        padding: 15px;
        margin: 20px 0;
        border-left: 4px solid #1d0093;
    }

    .documents-modal-document-info strong {
        color: #1d0093;
    }

    .documents-btn-modal {
        padding: 12px 30px;
        border-radius: 10px;
        font-weight: 600;
        font-size: 0.9rem;
        border: none;
        transition: all 0.3s ease;
        min-width: 140px;
    }

    .documents-btn-modal-approve {
        background: linear-gradient(135deg, #28a745, #20c997);
        color: white;
    }

    .documents-btn-modal-approve:hover {
        background: linear-gradient(135deg, #218838, #1e9e7f);
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
    }

    .documents-btn-modal-reject {
        background: linear-gradient(135deg, #dc3545, #e83e8c);
        color: white;
    }

    .documents-btn-modal-reject:hover {
        background: linear-gradient(135deg, #c82333, #d91a7a);
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(220, 53, 69, 0.3);
    }

    .documents-btn-modal-cancel {
        background: #6c757d;
        color: white;
    }

    .documents-btn-modal-cancel:hover {
        background: #5a6268;
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(108, 117, 125, 0.3);
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .documents-table-header {
            padding: 15px 20px;
        }
        
        .documents-table-header h3 {
            font-size: 1.3rem;
        }
        
        #documentsDataTable thead th,
        #documentsDataTable tbody td {
            padding: 12px 10px;
        }
        
        .documents-action-buttons {
            flex-direction: column;
            gap: 6px;
        }
        
        .documents-btn-action {
            width: 32px;
            height: 32px;
            font-size: 0.8rem;
        }
        
        .documents-table-controls {
            padding: 15px 20px;
        }
    }

    @media (max-width: 576px) {
        .documents-data-table-container {
            border-radius: 12px;
            margin: 10px;
        }
        
        .documents-table-header {
            padding: 12px 15px;
        }
        
        .documents-table-header h3 {
            font-size: 1.1rem;
        }
        
        #documentsDataTable thead th {
            font-size: 0.8rem;
            padding: 10px 8px;
        }
        
        #documentsDataTable tbody td {
            padding: 10px 8px;
            font-size: 0.85rem;
        }
        
        .documents-pagination .page-link {
            padding: 8px 12px;
            font-size: 0.8rem;
            margin: 0 2px;
            min-width: 40px;
        }
    }
</style>

    <div class="container-fluid py-4">
        <div class="documents-data-table-container">
            <div class="documents-table-header">
                <h3><i class="fas fa-file-alt"></i>Document Workflow Management</h3>
            </div>
            
            <div class="table-responsive">
                <table id="documentsDataTable" class="table table-hover w-100">
                    <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Date</th>
                            <th>File Name</th>
                            <th>File Type</th>
                            <th>Created By</th>
                            <th>Department</th>
                            <th>Assign To</th>
                            <th>Final Approver</th>
                            <th>Approver Dept</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Data will be populated by DataTables -->
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Approval Modal -->
    <div class="modal fade documents-modal-confirm documents-modal-approve" id="approveModal" tabindex="-1" style="display: none">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-check-circle me-2"></i>Approve Document</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="documents-modal-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h4 class="mb-3 text-dark">Confirm Approval</h4>
                    <p class="text-muted mb-4">You are about to approve this document. This action will move the document to the next stage and notify all stakeholders.</p>
                    
                    <div class="documents-modal-document-info">
                        <div class="row">
                            <div class="col-6">
                                <strong>Document ID:</strong><br>
                                <span id="approveDocId">-</span>
                            </div>
                            <div class="col-6">
                                <strong>File Name:</strong><br>
                                <span id="approveFileName">-</span>
                            </div>
                        </div>
                    </div>
                    
                   <!--  <div class="mt-4">
                        <label class="form-label text-start w-100">Additional Comments (Optional)</label>
                        <textarea class="form-control" rows="3" placeholder="Add any additional comments or notes..."></textarea>
                    </div> -->
                </div>
                <div class="modal-footer justify-content-center">
                    <button type="button" class="btn documents-btn-modal documents-btn-modal-cancel me-3" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn documents-btn-modal documents-btn-modal-approve" id="confirmApprove">
                        <i class="fas fa-check me-2"></i>Approve Document
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Rejection Modal -->
    <div class="modal fade documents-modal-confirm documents-modal-reject" id="rejectModal" tabindex="-1" style="display: none">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-times-circle me-2"></i>Reject Document</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="documents-modal-icon">
                        <i class="fas fa-times-circle"></i>
                    </div>
                    <h4 class="mb-3 text-dark">Confirm Rejection</h4>
                    <p class="text-muted mb-4">You are about to reject this document. Please provide a detailed reason for rejection as it will be shared with the document owner.</p>
                    
                    <div class="documents-modal-document-info">
                        <div class="row">
                            <div class="col-6">
                                <strong>Document ID:</strong><br>
                                <span id="rejectDocId">-</span>
                            </div>
                            <div class="col-6">
                                <strong>File Name:</strong><br>
                                <span id="rejectFileName">-</span>
                            </div>
                        </div>
                    </div>
                    
                    <div class="mt-4">
                        <label class="form-label text-start w-100">Reason for Rejection <span class="text-danger">*</span></label>
                        <textarea class="form-control" rows="3" id="rejectionComment" placeholder="Please provide detailed reason for rejection..." required></textarea>
                        <div class="form-text text-danger">This field is required for rejection.</div>
                    </div>
                </div>
                <div class="modal-footer justify-content-center">
                    <button type="button" class="btn documents-btn-modal documents-btn-modal-cancel me-3" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn documents-btn-modal documents-btn-modal-reject" id="confirmReject">
                        <i class="fas fa-times me-2"></i>Reject Document
                    </button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Assign Modal -->
<div class="modal fade documents-modal-confirm documents-modal-assign" id="assignModal" tabindex="-1" style="display: none;">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-user-plus me-2"></i>Assign Task</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <div class="documents-modal-icon">
                    <i class="fas fa-user-plus"></i>
                </div>
                <h4 class="mb-3 text-dark">Assign Document</h4>
                <p class="text-muted mb-4">
                    Select a department and user to assign this document. Once assigned, the selected user will be notified.
                </p>

                <div class="documents-modal-document-info mb-4">
                    <div class="row">
                        <div class="col-6">
                            <strong>Document ID:</strong><br>
                            <span id="assignDocId">-</span>
                        </div>
                        <div class="col-6">
                            <strong>File Name:</strong><br>
                            <span id="assignFileName">-</span>
                        </div>
                    </div>
                </div>

                <!-- Department Dropdown -->
                <div class="form-group mb-3">
                    <label for="departmentDropdown" class="form-label fw-semibold">Department:</label>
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

                <!-- User Dropdown -->
                <div class="form-group mb-3">
                    <label for="assignUserDropdown" class="form-label fw-semibold">User:</label>
                    <select id="assignUserDropdown" class="form-control"></select>
                    <span id="user-validation" class="hide error-text text-danger small">User cannot be empty.</span>
                </div>

                <!-- Comment Textarea -->
                <div class="form-group mb-2">
                    <label for="assignComment" class="form-label fw-semibold">Comment:</label>
                    <textarea id="assignComment" class="form-control" rows="3" placeholder="Enter your comment..."></textarea>
                    <span id="assignComment-validation" class="hide error-text text-danger small">Assign Comment cannot be empty.</span>
                </div>
            </div>

            <div class="modal-footer justify-content-center">
                <button type="button" class="btn documents-btn-modal documents-btn-modal-cancel me-3" data-bs-dismiss="modal">
                    Cancel
                </button>
                <button type="button" class="btn documents-btn-modal documents-btn-modal-approve" id="confirmAssignButton">
                    <i class="fas fa-user-check me-2"></i>Assign Task
                </button>
            </div>
        </div>
    </div>
</div>


    <!-- JavaScript Libraries -->
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>
    <script src="https://cdn.datatables.net/responsive/2.5.0/js/dataTables.responsive.min.js"></script>
    <script src="https://cdn.datatables.net/responsive/2.5.0/js/responsive.bootstrap5.min.js"></script>

    <script>
        var table;
        $(document).ready(function () {
            const table = $('#documentsDataTable').DataTable({
                columns: [
                    { 
                        data: 'sNo',
                        className: 'text-center fw-bold'
                    },
                    { 
                        data: 'createDate',
                        render: function(data) {
                            if (!data) return "-";
                            return new Date(data).toLocaleDateString('en-IN', {
                                year: 'numeric',
                                month: 'short',
                                day: 'numeric'
                            });
                        }
                    },
                    { 
                        data: 'folderName',
                        render: function(data, type, row) {
                            let iconClass = 'fas fa-file';
                            let fileIconClass = 'documents-file-pdf';
                            
                            if (row.fileType === 'pdf') {
                                iconClass = 'fas fa-file-pdf';
                                fileIconClass = 'documents-file-pdf';
                            } else if (row.fileType === 'doc') {
                                iconClass = 'fas fa-file-word';
                                fileIconClass = 'documents-file-doc';
                            } else if (row.fileType === 'xls') {
                                iconClass = 'fas fa-file-excel';
                                fileIconClass = 'documents-file-xls';
                            }
                            
                            return '<div class="d-flex align-items-center">' +
                                   '<div class="documents-file-type-icon ' + fileIconClass + '">' +
                                   '<i class="' + iconClass + '"></i>' +
                                   '</div>' +
                                   '<span class="fw-semibold">' + data + '</span>' +
                                   '</div>';
                        }
                    },
                    { 
                        data: 'fileType',
                        render: function(data) {
                            return data ? data.toUpperCase() : "-";
                        }
                    },
                    { data: 'uploadedBy' },
                    { data: 'uploadedDepartment' },
                    { data: 'assignedTo' },
                    { data: 'approverName' },
                    { data: 'approverDepartment' },
                    { 
                        data: 'status',
                        render: function(data) {
                            var statusClass = 'documents-status-pending';
                            var statusIcon = 'fas fa-clock';
                            var statusText = 'Pending';
                            
                            if (data === 'return for correction') {
                                statusClass = 'documents-status-in-progress';
                                statusIcon = 'fas fa-spinner';
                                statusText = 'Return For Correction';
                            } else if (data === 'approved') {
                                statusClass = 'documents-status-approved';
                                statusIcon = 'fas fa-check-circle';
                                statusText = 'Approved';
                            } else if (data === 'rejected') {
                                statusClass = 'documents-status-rejected';
                                statusIcon = 'fas fa-times-circle';
                                statusText = 'Rejected';
                            } else if (data === 'completed') {
                                statusClass = 'documents-status-completed';
                                statusIcon = 'fas fa-flag-checkered';
                                statusText = 'Completed';
                            }

                            return '<span class="documents-status-badge ' + statusClass + '">' +
                                       '<i class="' + statusIcon + '"></i> ' + statusText +
                                   '</span>';
                        }
                    },
                    {
                        data: null,
                        orderable: false,
                        className: 'text-center',
                        render: function(data, type, row) {
                            var currentUserId = <%= themeDisplay.getUserId() %>;
                            var actions = '<div class="documents-action-buttons">';
                            actions += '<button class="documents-btn-action documents-btn-view" title="View Folder" ' +
                                       'onclick="viewFolder(' + row.folderId + ', \'' + row.folderName.replace(/'/g, "\\'") + '\', ' + row.creatorId + ')">' +
                                       '<i class="fas fa-eye"></i></button>';
                            if (row.isNhoAdmin) {
                            	
                           	   actions += '<button class="documents-btn-action documents-btn-approve" title="Approve" ' +
                              'data-sno="' + row.sNo + '" data-filename="' + row.folderName + '" ' +
                              'onclick="approveRow(this, ' + row.folderId + ')">' +
                               '<i class="fas fa-check"></i></button>';

                                actions += '<button class="documents-btn-action documents-btn-reject" title="Reject" ' +
                                'data-sno="' + row.sNo + '" data-filename="' + row.folderName + '" ' +
                                           'onclick="deleteRow(this, ' + row.folderId + ')">' +
                                           '<i class="fas fa-times"></i></button>';

                                actions += '<button class="documents-btn-action documents-btn-assign" title="Assign To" ' +
                                           'data-sno="' + row.sNo + '" data-filename="' + row.folderName + '" ' +
                                           'onclick="assignRow(this, ' + row.folderId + ')">' +
                                           '<i class="fas fa-share-alt"></i></button>';
                            } 
                            else {
                                // Approve  only for approver
                                if (currentUserId == row.approverUserId) {
                                	 actions += '<button class="documents-btn-action documents-btn-approve" title="Approve" ' +
                                     'data-sno="' + row.sNo + '" data-filename="' + row.folderName + '" ' +
                                     'onclick="approveRow(this, ' + row.folderId + ')">' +
                                     '<i class="fas fa-check"></i></button>';
                                }

                                // Reject  only if not approved & not creator
                                if (row.status.toLowerCase() !== 'approved' && currentUserId != row.creatorId) {
                                    actions += '<button class="documents-btn-action documents-btn-reject" title="Reject" ' +
                                    'data-sno="' + row.sNo + '" data-filename="' + row.folderName + '" ' +
                                               'onclick="deleteRow(this, ' + row.folderId + ')">' +
                                               '<i class="fas fa-times"></i></button>';
                                }

                                // Assign  only if not creator
                                if (currentUserId != row.creatorId) {
                                    actions += '<button class="documents-btn-action documents-btn-assign" title="Assign To" ' +
                                               'data-sno="' + row.sNo + '" data-filename="' + row.folderName + '" ' +
                                               'onclick="assignRow(this, ' + row.folderId + ')">' +
                                               '<i class="fas fa-share-alt"></i></button>';
                                }
                            }

                            actions += '</div>';
                            return actions;
                        }

                    }
                ],
                responsive: true,
                language: {
                    search: "_INPUT_",
                    searchPlaceholder: "Search folders...",
                    lengthMenu: "_MENU_ records per page",
                    zeroRecords: "No files found",
                    info: "Showing _START_ to _END_ of _TOTAL_ folders",
                    infoEmpty: "No files available",
                    infoFiltered: "(filtered from _MAX_ total folders)",
                    paginate: {
                        first: '<i class="fas fa-angle-double-left"></i>',
                        last: '<i class="fas fa-angle-double-right"></i>',
                        next: '<i class="fas fa-angle-right"></i>',
                        previous: '<i class="fas fa-angle-left"></i>'
                    }
                },
                pageLength: 5,
                order: [[0, 'asc']],
                drawCallback: function() {
                    $('.pagination').addClass('documents-pagination');
                }
            });

            // Fetch and load assigned folders
            fetchAssignedFolders(table);
        });

        //  Fetch data and fill DataTable
        function fetchAssignedFolders(table) {
            $.ajax({
                type: "GET",
                url: "${fetchAssignedFoldersURL}",
                success: function (data) {
                    try {
                        var parsedData = $.map(data, function(folder, index) {
                            return {
                                sNo: index + 1,
                                folderId: folder.folderId,
                                folderName: folder.folderName || "N/A",
                                fileType: folder.fileType || "N/A",
                                createDate: folder.createDate || "-",
                                uploadedBy: folder.uploadedBy || "N/A",
                                uploadedDepartment: folder.uploadedDepartment || "N/A",
                                assignedTo: folder.assignedTo || "N/A",
                                approverName: folder.approverName || "N/A",
                                approverDepartment: folder.approverDepartment || "N/A",
                                status: folder.status ? folder.status.toLowerCase() : "pending",
                                creatorId: folder.creatorId,
                                approverUserId: folder.approverUserId,
                                isNhoAdmin: folder.isNhoAdmin || false
                            };
                        });

                        table.clear().rows.add(parsedData).draw();
                    } catch (e) {
                        console.error("Error processing folders", e);
                    }
                },
                error: function (xhr, status, error) {
                    console.error("Failed to fetch assigned folders", error);
                }
            });
        }

        //view folder/file code
         function viewFolder(folderId, folderName,folderCreatorId) {
	      debugger;
	        // Store values secretly in sessionStorage
	        sessionStorage.setItem("folderId", folderId);
	        sessionStorage.setItem("folderName", folderName);
	        sessionStorage.setItem("folderCreatorId", folderCreatorId);
	        // Navigate without showing in URL
	        window.location.href = "/file-detail";
	   }
        
       //approve file code

        var approveRowReference = null;
		var approveFolderId = null;
		
       function approveRow(button,folderId) {
        debugger;
   	   currentDocumentId = $(button).data('sno');
       currentDocumentName = $(button).data('filename');
          
       $('#approveDocId').text('DOC-' + currentDocumentId.toString().padStart(3, '0'));
       $('#approveFileName').text(currentDocumentName);
	   approveFolderId = folderId;
	   approveRowReference = $(button).closest("tr");
	   $('#approveModal').modal('show');
	 }

       $(document).on("click", "#confirmApprove", function () {
    		debugger;
    	    if (approveRowReference === null || approveFolderId === null) return;
    	    updateDocumentStatus("","","approve","","",approveFolderId);
    	});
       
       //assign file code
       
        var assignRowReference = null;
		var assignId = null;
		var assignFolderId = null;
       
       function assignRow(button,folderId) {
		debugger;
		assignDocId = $(button).data('sno');
		assignFileName = $(button).data('filename');
	          
       $('#assignDocId').text('DOC-' + assignDocId.toString().padStart(3, '0'));
       $('#assignFileName').text(assignFileName);
	       
		assignFolderId = folderId;
		assignRowReference = $(button).closest("tr");
	    $('#assignModal').modal('show');
	}
       
      $(document).on("click", "#confirmAssignButton", function () {
    	 debugger;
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
      
      
      //complete file reject code
      var rejectFolderId=null;
      var deleteRowReference = null;
      
      function deleteRow(button,folderId) {
    	rejectDocId = $(button).data('sno');
  		rejectFileName = $(button).data('filename');
  	          
        $('#rejectDocId').text('DOC-' + rejectDocId.toString().padStart(3, '0'));
        $('#rejectFileName').text(rejectFileName);
	    rejectFolderId = folderId;
	    deleteRowReference = $(button).closest("tr");
	    $('#rejectModal').modal('show');
	}
      
      $(document).on("click", "#confirmReject", function () {
    	  debugger;
    		let comment=$("#rejectionComment").val();
    	    if (deleteRowReference === null || rejectFolderId === null || comment.trim() === '') {
    	    	if(comment.trim() === ''){
    	    		$("#rejection-validation").removeClass("hide");
    	    	}else{
    	    		$("#rejection-validation").addClass("hide");
    	    	}
    	    	return;
    	    }
    	    updateDocumentStatus("","","reject","",comment,rejectFolderId);
    	});
    </script>
    <%}%>