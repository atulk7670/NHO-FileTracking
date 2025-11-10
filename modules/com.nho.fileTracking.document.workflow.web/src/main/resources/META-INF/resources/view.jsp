<%@page import="com.liferay.expando.kernel.service.ExpandoValueLocalServiceUtil"%>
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
<%@ page import="com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil" %>
<%@ page import="com.liferay.document.library.kernel.model.DLFolder" %>
<%@ page import="java.util.List" %>

 
<style>

/* Main Content Styles */
.document-flow-app .main-content {
    background: rgba(255, 255, 255, 0.9);
    backdrop-filter: blur(10px);
    border-radius: 16px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
    border: 1px solid rgba(255, 255, 255, 0.8);
    overflow: hidden;
}
.document-flow-app .wizard-outer-wrap{
 max-width:1366px;
 margin:auto;
 background: rgba(255, 255, 255, 0.9);
    backdrop-filter: blur(10px);
    border-radius: 16px;
    padding: 25px;
    border: 1px solid rgba(255, 255, 255, 0.8);
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.document-flow-app .wizard-header {
    background: rgba(99, 102, 241, 0.05);
    padding: 25px 30px;
    border-bottom: 1px solid rgba(226, 232, 240, 0.8);
    border-radius:20px;
}

.document-flow-app .step-indicator {
    display: flex;
    justify-content: space-between;
    position: relative;
}

.document-flow-app .step-indicator::before {
    content: '';
    position: absolute;
    top: 20px;
    left: 0;
    right: 0;
    height: 3px;
    background: rgba(226, 232, 240, 0.8);
    z-index: 1;
}

.document-flow-app .step {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 10px;
    position: relative;
    z-index: 2;
}

.document-flow-app .step-number {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: rgba(226, 232, 240, 0.8);
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    transition: all 0.3s ease;
    border: 2px solid transparent;
    color: #64748b;
}

.document-flow-app .step.active .step-number {
    background: #6366f1;
    color: white;
    border-color: #8b5cf6;
    box-shadow: 0 0 0 5px rgba(99, 102, 241, 0.2);
}

.document-flow-app .step.completed .step-number {
    background: #10b981;
    color: white;
}

.document-flow-app .step-label {
    font-size: 0.9rem;
    font-weight: 600;
    color: #64748b;
}

.document-flow-app .step.active .step-label {
    color: #6366f1;
}

.document-flow-app .wizard-content {
    padding: 30px 0px;
}

.document-flow-app .step-content {
    display: none;
}

.document-flow-app .step-content.active {
    display: block;
    animation: fadeIn 0.5s ease;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(10px); }
    to { opacity: 1; transform: translateY(0); }
}

.document-flow-app .section-title {
    font-size: 1.5rem;
    font-weight: 700;
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 10px;
    color: #1e293b;
}

.document-flow-app .section-title i {
    color: #6366f1;
}

.document-flow-app .section-subtitle {
    color: #64748b;
    margin-bottom: 25px;
    font-size: 1rem;
}

/* Form Styles */
.document-flow-app .form-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    margin-bottom: 25px;
}

.document-flow-app .form-group {
    margin-bottom: 20px;
}

.document-flow-app .form-group.full-width {
    grid-column: 1 / -1;
}

.document-flow-app label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
    color: #475569;
}

.document-flow-app .input-with-icon {
    position: relative;
}

.document-flow-app .input-icon {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #94a3b8;
    z-index: 2;
}

/* Input Styles */
.document-flow-app input,
.document-flow-app textarea,
.document-flow-app select {
    width: 100%;
    padding: 15px 15px 15px 45px;
    background: rgba(255, 255, 255, 0.8);
    border: 1px solid rgba(226, 232, 240, 0.8);
    border-radius: 12px;
    font-size: 1rem;
    color: #475569;
    transition: all 0.3s ease;
}

.document-flow-app input:focus,
.document-flow-app textarea:focus,
.document-flow-app select:focus {
    outline: none;
    border-color: #6366f1;
    box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.2);
    background: rgba(255, 255, 255, 0.95);
}

.document-flow-app textarea {
    resize: vertical;
}

.document-flow-app input::placeholder,
.document-flow-app textarea::placeholder {
    color: #94a3b8;
    opacity: 1;
}

/* Select Specific Styles */
.document-flow-app select {
    appearance: none;
    background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%2364748b' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
    background-repeat: no-repeat;
    background-position: right 15px center;
    background-size: 16px;
    cursor: pointer;
}

.document-flow-app select option {
    background-color: white;
    color: #475569;
}

/* File Upload Styles */
.document-flow-app .file-upload-area {
    border: 2px dashed rgba(148, 163, 184, 0.5);
    border-radius: 12px;
    padding: 40px 30px;
    text-align: center;
    margin-bottom: 20px;
    transition: all 0.3s ease;
    cursor: pointer;
    background: rgba(255, 255, 255, 0.5);
}

.document-flow-app .file-upload-area:hover {
    border-color: #6366f1;
    background: rgba(99, 102, 241, 0.05);
}

.document-flow-app .file-upload-area i {
    font-size: 3.5rem;
    color: #6366f1;
    margin-bottom: 15px;
}

.document-flow-app .file-upload-area p {
    color: #64748b;
    margin-bottom: 20px;
}

.document-flow-app .upload-btn {
    display: inline-block;
    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
    color: white;
    padding: 12px 25px;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    font-weight: 600;
    border: none;
}

.document-flow-app .upload-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(99, 102, 241, 0.4);
}

.document-flow-app .uploaded-files {
    margin-top: 20px;
    max-height: 260px;
    overflow-y: auto;
    overflow-x: hidden;
}

.document-flow-app .file-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 20px;
    background: rgba(255, 255, 255, 0.8);
    border-radius: 12px;
    margin-bottom: 10px;
    transition: all 0.3s ease;
    border: 1px solid rgba(226, 232, 240, 0.8);
}

.document-flow-app .file-item:hover {
    background: rgba(99, 102, 241, 0.05);
    transform: translateX(5px);
}

.document-flow-app .file-info {
    display: flex;
    align-items: center;
    gap: 15px;
}

.document-flow-app .file-icon {
    color: #6366f1;
    font-size: 1.8rem;
}

.document-flow-app .file-name {
    font-weight: 600;
    margin-bottom: 5px;
    color: #475569;
}

.document-flow-app .file-size {
    font-size: 0.9rem;
    color: #64748b;
}

/* Button Styles */
.document-flow-app .btn {
    padding: 12px 25px;
    border: none;
    border-radius: 12px;
    cursor: pointer;
    font-weight: 600;
    transition: all 0.3s ease;
    display: inline-flex;
    align-items: center;
    gap: 8px;
}

.document-flow-app .btn-primary {
    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
    color: white;
}

.document-flow-app .btn-primary:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(99, 102, 241, 0.4);
}

.document-flow-app .btn-secondary {
    background: rgba(255, 255, 255, 0.8);
    color: #475569;
    border: 1px solid rgba(226, 232, 240, 0.8);
}

.document-flow-app .btn-secondary:hover {
    background: rgba(99, 102, 241, 0.05);
    transform: translateY(-2px);
}

.document-flow-app .wizard-actions {
    display: flex;
    justify-content: space-between;
    padding-top: 15px;
}

/* Review Styles */
.document-flow-app .review-summary-info{
    background: rgba(99, 102, 241, 0.05);
    border-radius: 12px;
    padding: 25px;
    margin-bottom: 25px;
    border-left: 4px solid #6366f1;
}
.document-flow-app .review-summary {
    background: rgba(255, 255, 255, 0.8);
    border-radius: 8px;
    padding: 15px;
    margin-bottom: 4px;
    border-left: 3px solid #6366f1;
}

.doc-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 8px;
}

.doc-header h5 {
    margin: 0;
    font-size: 14px;
    color: #475569;
}

.btn-download {
    background: transparent;
    color: #6366f1;
    border: 1px solid #6366f1;
    border-radius: 4px;
    width: 50px;
    height: 30px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.2s ease;
}

.btn-download:hover {
    background: #6366f1;
    color: white;
}

.review-summary h5 {
    font-size: 13px;
    margin: 10px 0 5px 0;
    color: #475569;
}

.review-summary p {
    margin: 0 0 5px 0;
    font-size: 14px;
    line-height: 1.3;
    color: #64748b;
}


.document-flow-app .review-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
    max-height: 600px;
    overflow-y: scroll;
}
/* Thin scrollbar styling for multiple elements */
.document-flow-app .review-grid,
.document-flow-app .uploaded-files,
.document-flow-app .review-summary {
    scrollbar-width: thin;
    scrollbar-color: #6366f1 rgba(226, 232, 240, 0.5);
}

.document-flow-app .review-grid::-webkit-scrollbar,
.document-flow-app .uploaded-files::-webkit-scrollbar,
.document-flow-app .review-summary::-webkit-scrollbar {
    width: 3px;
}

.document-flow-app .review-grid::-webkit-scrollbar-track,
.document-flow-app .uploaded-files::-webkit-scrollbar-track,
.document-flow-app .review-summary::-webkit-scrollbar-track {
    background: rgba(226, 232, 240, 0.5);
    border-radius: 3px;
}

.document-flow-app .review-grid::-webkit-scrollbar-thumb,
.document-flow-app .uploaded-files::-webkit-scrollbar-thumb,
.document-flow-app .review-summary::-webkit-scrollbar-thumb {
    background: #6366f1;
    border-radius: 3px;
}

.document-flow-app .review-grid::-webkit-scrollbar-thumb:hover,
.document-flow-app .uploaded-files::-webkit-scrollbar-thumb:hover,
.document-flow-app .review-summary::-webkit-scrollbar-thumb:hover {
    background: #4f46e5;
}

.document-flow-app .review-item {
    margin-bottom: 15px;
}

.document-flow-app .review-label {
    font-weight: 600;
    color: #64748b;
    margin-bottom: 5px;
    font-size: 0.9rem;
}

.document-flow-app .review-value {
    color: #475569;
    font-weight: 500;
}

/* Responsive Design */
@media (max-width: 1024px) {
    .document-flow-app .app-outer-wrap {
        grid-template-columns: 1fr;
    }
    
    .document-flow-app .sidebar {
        display: none;
    }
    
    .document-flow-app .form-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 768px) {
    .document-flow-app .header-content {
        flex-direction: column;
        gap: 15px;
        text-align: center;
    }
    
    .document-flow-app .user-info {
        width: 100%;
        justify-content: center;
    }
    
    .document-flow-app .user-dropdown {
        right: 50%;
        transform: translateX(50%) translateY(-10px);
    }
    
    .document-flow-app .user-info:hover .user-dropdown {
        transform: translateX(50%) translateY(0);
    }
    
    .document-flow-app .step-indicator {
        flex-direction: column;
        gap: 20px;
    }
    
    .document-flow-app .step-indicator::before {
        display: none;
    }
    
    .document-flow-app .review-grid {
        grid-template-columns: 1fr;
    }
}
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

#commentBody{
     overflow: visible !important;
     position: relative;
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


/*popup css*/
/* Backdrop blur */
.custom-modal-backdrop {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(10, 31, 68, 0.7);
    backdrop-filter: blur(10px);
    z-index: 1040;
    display: none;
}

/* Modal container */
.custom-user-modal {
    z-index: 1050;
}

/* Modal content box */
.custom-user-modal .modal-content {
    border-radius: 20px;
    border: 1px solid rgba(255, 255, 255, 0.2);
    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
    overflow: hidden;
    font-family: 'Inter', sans-serif;
}

/* Header with logo and close button */
.custom-user-modal .modal-header {
    background: linear-gradient(135deg, #0a1f44 0%, #1e3a8a 100%);
    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
    padding: 25px 30px;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.custom-user-modal .modal-header .modal-logo {
    height: 45px;
}

.custom-user-modal .modal-header .close {
    background: rgba(255, 255, 255, 0.2);
    border: none;
    border-radius: 10px;
    color: white;
    opacity: 0.8;
    transition: all 0.3s ease;
    padding: 8px;
    width: 40px;
    height: 40px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0;
    font-size: 1.2rem;
}

.custom-user-modal .modal-header .close:hover {
    opacity: 1;
    background: rgba(255, 255, 255, 0.3);
    transform: scale(1.05);
}

/* Body */
.custom-user-modal .modal-body {
    padding: 35px;
    background: transparent;
    text-align: center;
}

/* Footer buttons */
.custom-user-modal .modal-footer {
    border-top: 1px solid rgba(0, 0, 0, 0.1);
    padding: 25px 35px;
    background: rgba(248, 250, 252, 0.8);
    display: flex;
    gap: 15px;
    justify-content: center;
}

/* Buttons */
.custom-user-modal .btn {
    padding: 14px 28px;
    border: none;
    border-radius: 12px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    font-family: 'Inter', sans-serif;
    font-size: 15px;
    min-width: 120px;
}

.custom-user-modal .close-btn {
    background: #64748b;
    color: white;
    border: 2px solid #64748b;
}

.custom-user-modal .close-btn:hover {
    background: #475569;
    border-color: #475569;
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(100, 116, 139, 0.3);
}

.custom-user-modal .update-btn {
    background: linear-gradient(135deg, #f59e0b 0%, #fbbf24 100%);
    color: #0a1f44;
    border: 2px solid transparent;
}

.custom-user-modal .update-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(245, 158, 11, 0.4);
}

/* Success message text */
.custom-user-modal .delete-modal-title {
    color: #1e293b;
    margin-bottom: 15px;
    font-size: 1.6rem;
    font-weight: 700;
}

.custom-user-modal .delete-modal-text {
    color: #64748b;
    font-size: 16px;
    line-height: 1.6;
}

/* Hide default Bootstrap backdrop */
.modal-backdrop {
    display: none !important;
}

body.modal-open {
    overflow: auto !important;
    padding-right: 0 !important;
}

/* Responsive tweak */
@media (max-width: 768px) {
    .custom-user-modal .modal-dialog {
        margin: 1rem;
        max-width: calc(100% - 2rem);
    }
    .custom-user-modal .modal-body {
        padding: 25px;
    }
    .custom-user-modal .modal-header,
    .custom-user-modal .modal-footer {
        padding: 20px 25px;
    }
}

.custom-user-modal .modal-logo {
    width: 120px;
    height: auto;
}

.success-title {
    font-size: 22px;
    font-weight: 600;
    color: #333;
}

.success-text {
    font-size: 16px;
    color: #555;
}

.modal-footer .btn {
    padding: 8px 20px;
    border-radius: 6px;
}

.modal-footer .btn-primary {
    background-color: #007bff;
    border: none;
}


</style>
<% if(friendlyURL=="document-workflow") { %>
<div class="wizard-outer-wrap">
      <div class="wizard-header">
          <div class="step-indicator">
              <div class="step active" data-step="1">
                  <div class="step-number">1</div>
                  <div class="step-label">File Information</div>
              </div>
              <div class="step" data-step="2">
                  <div class="step-number">2</div>
                  <div class="step-label">Document Upload</div>
              </div>
              <div class="step" data-step="3">
                  <div class="step-number">3</div>
                  <div class="step-label">Final Submission</div>
              </div>
          </div>
      </div>

        <div class="wizard-content">
         <!-- Step 1: File Information -->
       <div class="step-content active" id="step1">
           <h2 class="section-title"><i class="fas fa-info-circle"></i> File Information</h2>
           <p class="section-subtitle">Please provide the basic information about the file.</p>
           
           <div class="form-grid">
               <div class="form-group">
                   <label for="fileName">Name of File</label>
                   <div class="input-with-icon">
                       <i class="fas fa-file-signature input-icon"></i>
                       <input type="text" id="fileName" placeholder="Enter file name">
                        <span id="folderNameValidation" class="hide error-text">Please enter File Name</span>
                   </div>
               </div>
               
               <div class="form-group">
                   <label for="fileType">Type of File</label>
                                   <div class="input-with-icon">
                                       <i class="fas fa-file-alt input-icon"></i>
                                       <input type="text" id="fileType" placeholder="Enter file Type">
                                       <span id="fileTypeValidation" class="hide error-text">Please enter File Type</span>
                                  </div>
                               </div>
               
               
               <div class="form-group">
                   <label for="final-approved-dept">Final Approver Department</label>
                   <div class="input-with-icon">
                       <i class="fas fa-building input-icon"></i>
                       <select id="final-approved-dept">
                           <option selected disabled>Select department</option>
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
                        <span id="folderApproverDepartmentNameValidation" class="hide error-text">Please enter Final Approver Department</span>
                   </div>
               </div>
               
               <div class="form-group">
                   <label for="final-approved-name">Final Approver Name</label>
                   <div class="input-with-icon">
                       <i class="fas fa-user-check input-icon"></i>
                       <select id="final-approved-name"></select>
                       <span id="folderApproverNameValidation" class="hide error-text">Please enter Final Approver Name</span>
                   </div>
               </div>
               <div class="form-group">
				    <label for="relatedTo">Related To</label>
				    <div class="input-with-icon">
				        <i class="fas fa-link input-icon"></i>
				        <select id="relatedTo">
				            <option value="">Select related department</option>
				            <%
				                long groupId = themeDisplay.getScopeGroupId();
				                List<DLFolder> rootFolders = DLFolderLocalServiceUtil.getFolders(groupId, 0);
				
				                for (DLFolder folder : rootFolders) {
				                    String value = ExpandoValueLocalServiceUtil.getData(
				                        folder.getCompanyId(),
				                        DLFolder.class.getName(),
				                        "CUSTOM_FIELDS",
				                        "createdByCode",
				                        folder.getFolderId(),
				                        "false" // default if not found
				                    );
				
				                    if ("true".equalsIgnoreCase(value)) {
				            %>
				                        <option value="<%= folder.getFolderId() %>">
				                            <%= folder.getName() %>
				                        </option>
				            <%
				                    }
				                }
				            %>
				        </select>
				    </div>
				</div>
				<div class="form-group">
                   <label for="fileName">File ID</label>
                   <div class="input-with-icon">
                       <i class="fas fa-file-signature input-icon"></i>
                       <input type="text" id="fileName" placeholder="Enter file name">
                        <span id="folderNameValidation" class="hide error-text">Please enter File ID</span>
                   </div>
               </div>
               <div class="form-group">
			    <label for="file-priority">File Priority</label>
			    <div class="input-with-icon">
			        <i class="fas fa-flag input-icon"></i>
			        <select id="file-priority">
			            <option selected disabled>Select Priority</option>
			            <option value="HIGH">High</option>
			            <option value="MEDIUM">Medium</option>
			            <option value="LOW">Low</option>
			        </select>
			        <span id="filePriorityValidation" class="hide error-text">
			            Please select a file priority
			        </span>
			    </div>
			</div>

               
               
				   <div class="form-group full-width">
                   <label for="fileDescription">Description</label>
                   <div class="input-with-icon">
                       <i class="fas fa-align-left input-icon"></i>
                       <textarea id="fileDescription" placeholder="Enter file description"></textarea>
                        <span id="folderDescValidation" class="hide error-text">Please enter File Description</span>
                   </div>
               </div>
               
           </div>
           
           <div class="wizard-actions">
               <div></div> <!-- Empty div for spacing -->
               <button class="btn btn-primary next-step" data-next="2" onclick="handleFolderCreate();">
                   Next <i class="fas fa-arrow-right"></i>
               </button>
           </div>
       </div>

       <!-- Step 2: Document Upload -->
       <div class="step-content" id="step2">
           <h2 class="section-title"><i class="fas fa-file-upload"></i> Document Upload</h2>
           <p class="section-subtitle">Upload the documents related to this file.</p>
           
           <div class="form-grid">
               <div class="form-group">
                   <label for="documentName">Document Name</label>
                   <div class="input-with-icon">
                       <i class="fas fa-file input-icon"></i>
                       <input type="text" id="documentName" placeholder="Enter document name">
                       <span id="docNameValidation" class="hide error-text">Please enter Document Name</span>
                   </div>
               </div>
               
               <div class="form-group full-width">
                   <label for="documentDescription">Description</label>
                   <div class="input-with-icon">
                       <i class="fas fa-align-left input-icon"></i>
                       <textarea id="documentDescription" placeholder="Enter document description"></textarea>
                        <span id="docDescValidation" class="hide error-text">Please enter Document Description</span>
                   </div>
               </div>
           </div>
           
           <div class="form-group">
               <label>Upload Files</label>
               <div class="file-upload-area" id="dropZone">
                   <i class="fas fa-cloud-upload-alt"></i>
                   <p>Drag & drop files here or click to browse</p>
                   <div class="upload-btn">Browse Files</div>
                   <input type="file" id="fileInput" style="display: none;">
                    <div id="selectedFileName" class="selected-file-name"></div>
               </div>
              
               <div class="add-document-btn-wrap">
				    <button class="btn btn-primary" id="addDocumentBtn" onclick="handleUpload();">
				        <i class="fas fa-plus-circle"></i> Add Document
				    </button>
			   </div>
			   
			    <div class="uploaded-files" id="uploadedFiles">
                   <!-- Uploaded files will appear here -->
               </div>
           </div>
           
           
           
           <div class="wizard-actions">
               <button class="btn btn-secondary prev-step" data-prev="1">
                   <i class="fas fa-arrow-left"></i> Previous
               </button>
               <button class="btn btn-primary next-step" data-next="3" onclick="goToSteps(3);">
                   Next <i class="fas fa-arrow-right"></i>
               </button>
           </div>
       </div>

       <!-- Step 3: Final Submission -->
       <div class="step-content" id="step3">
           <h2 class="section-title"><i class="fas fa-check-circle"></i> Final Submission</h2>
           <div class="review-summary-info">
               <p>Please review all entered details and uploaded files carefully before submitting. Once submitted, the file will be forwarded to the approver for further processing.</p>
           </div>
           
           <h3 class="section-title" style="font-size: 1.3rem;">Review Details</h3>
            
            <div class="review-grid">
			    <div class="review-item">
			        <div class="review-label">File Name</div>
			        <div class="review-value" id="reviewFileName">-</div>
			    </div>
			    <div class="review-item">
			        <div class="review-label">File Type</div>
			        <div class="review-value" id="reviewFileType">-</div>
			    </div>
			    <div class="review-item">
			        <div class="review-label">Related To</div>
			        <div class="review-value" id="reviewRelatedTo">-</div>
			    </div>
			    <div class="review-item">
			        <div class="review-label">File Description</div>
			        <div class="review-value" id="reviewFileDescription">-</div>
			    </div>
			    <div class="review-item">
			        <div class="review-label">Approver Department</div>
			        <div class="review-value" id="reviewApproverDepartment">-</div>
			    </div>
			    <div class="review-item">
			        <div class="review-label">Approver Name</div>
			        <div class="review-value" id="reviewApproverName">-</div>
			    </div>
            </div>
            
            
            <div class="wizard-actions">
                <button class="btn btn-secondary prev-step" data-prev="2">
                    <i class="fas fa-arrow-left"></i> Previous
                </button>
                <button class="btn btn-success" id="submitForm">
                    Submit <i class="fas fa-check"></i>
                </button>
            </div>
        </div>
    </div>
</div>

  <!-- Success Modal -->
<!-- <div class="modal" id="successModal">
    <div class="modal-content">
        <div class="success-message">
            <div class="success-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <div class="success-title">File Submitted Successfully!</div>
            <div class="success-text">
                Your file has been submitted and is now pending approval.
                You will be notified once it's reviewed.
            </div>

            Buttons at bottom
            <div class="modal-actions">
                <button class="btn btn-primary" id="viewFilesBtn">View Files</button>
                <button class="btn btn-primary" id="refreshBtn">Submit New File</button>
            </div>
        </div>
    </div>
</div> -->
<div class="modal fade custom-user-modal" id="successModal" tabindex="-1" aria-labelledby="successModalLabel" aria-hidden="true" data-backdrop="false" style="display: none;">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            
            <!-- Modal Header -->
            <div class="modal-header">
                <img src="/documents/d/guest/nho-logo-1" alt="NHO Hydrobharat Logo" class="modal-logo">
            </div>

            <!-- Modal Body -->
            <div class="modal-body">
                <div class="success-message text-center">
                    <div class="success-icon mb-3">
                        <i class="fas fa-check-circle" style="font-size: 50px; color: #28a745;"></i>
                    </div>
                    <h3 class="success-title mb-2">File Submitted Successfully!</h3>
                    <p class="success-text">
                        Your file has been submitted and is now pending approval.<br>
                        You will be notified once it's reviewed.
                    </p>
                </div>
            </div>

            <!-- Modal Footer -->
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-primary" id="viewFilesBtn">View Files</button>
                <button type="button" class="btn btn-primary" id="refreshBtn">Submit New File</button>
            </div>
        </div>
    </div>
</div>



<% } else if(friendlyURL=="document-admin") { %>

<div class="container-fluid dms-container" style="display:none;" id="documentsTableDiv">
  <div class="user-table data-table-box">
    <table id="dataTable" class="dt-table display">
      <thead>
        <tr>
          <th>S.No</th>
          <th>Task Id</th>
          <th>Created Date</th>
          <th>Document Name</th>
          <th>Uploaded By</th>
          <th>Department</th>
      <!--<th>Assigned To</th> -->
      <!--<th>Roles</th> -->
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

<div class="container-fluid dms-container">
  <div class="user-table data-table-box">
    <table id="assignedFoldersTable" class="dt-table display">
      <thead>
        <tr>
          <th>S.No</th>
          <th>Date</th>
          <th>File Name</th>
          <th>File Type</th>
          <th>Created By</th>
          <th>Department</th>
          <th>Assigned To</th>
          <th>Final Approver Name</th>
          <th>Final Approver Department</th>
          <th>Status</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody id="dataTableList">
      </tbody>
    </table>
  </div>
</div>

<!-- Reject Modal -->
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
        
        <div class="form-group mb-3">
		  <label for="documentDropdown" class="form-label">Select Document</label>
		  <select id="documentDropdown" class="form-control">
		  </select>
		  <span id="document-validation" class="hide error-text">Please select a document</span>
		</div>
		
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

<!-- Delete Document Modal -->
<div class="modal fade" id="deleteDocModal" tabindex="-1" aria-labelledby="deleteDocumentModalLabel" aria-hidden="true" style="display:none;">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <img src="/documents/d/guest/nho-logo-1" alt="Logo" class="modal-logo" height="55">
        <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
          <span><i class="fas fa-xmark"></i></span>
        </button>
      </div>
      <div class="modal-body">
        <h3 class="modal-title text-danger">Confirm Delete</h3>
        <p class="modal-description">Are you sure you want to delete this document? This action cannot be undone.</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn close-btn" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-danger" id="confirmDeleteDocButton">Delete</button>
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
        <h6>Document History</h6>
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

<!-- Folder History Modal -->
<div class="modal fade" id="folderHistoryModal" tabindex="-1" aria-labelledby="folderHistoryModalLabel" aria-hidden="true" style="display:none;">
  <div class="modal-dialog modal-xl">
    <div class="modal-content">
      
      <div class="modal-header">
        <h5 class="modal-title" id="folderHistoryModalLabel">File History</h5>
        <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
          <span><i class="fas fa-xmark"></i></span>
        </button>
      </div>
      
      <div class="modal-body">

        <!-- Folder Info Table -->
        <table class="table table-bordered">
          <thead>
            <tr>
              <th>File ID</th>
              <th>Current Status</th>
              <th>Created By</th>
              <th>Created On</th>
              <th>Approved On</th>
              <th>Approved By</th>
            </tr>
          </thead>
          <tbody id="folderInfoBody">
            <!-- Filled dynamically via JS -->
          </tbody>
        </table>

        <!-- Folder History Logs Table -->
        <br>
        <h6>File History</h6>
        <table class="table table-striped" id="folderLogsTable">
          <thead>
            <tr>
              <th>Date & Time</th>
              <th>Action</th>
              <th>Performed By</th>
              <th>Performed To</th>
              <th>Comment</th>
              <th>Status After Action</th>
            </tr>
          </thead>
          <tbody>
            <!-- Filled dynamically via JS -->
          </tbody>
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

<!-- Upload Document Modal -->
<div class="modal fade" id="uploadDocumentModal" tabindex="-1" aria-labelledby="uploadDocumentModalLabel" aria-hidden="true" style="display:none;">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">

      <!-- Modal Header -->
      <div class="modal-header">
        <img src="/documents/d/guest/nho-logo-1" alt="Logo" class="modal-logo" height="55">
        <h5 class="modal-title ms-3" id="uploadDocumentModalLabel">Upload New Document</h5>
        <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <!-- Modal Body -->
      <div class="modal-body">
        <form id="uploadDocumentForm">
          
          <!-- Document Name -->
          <div class="mb-3">
            <label for="uploadDocumentName" class="form-label fw-bold">Document Name</label>
            <input type="text" class="form-control" id="uploadDocumentName" placeholder="Enter document name" required>
            <span id="uploadDocumentNameValidation" class="hide error-text">Document Name cannot be empty</span>
          </div>

          <!-- Document Description -->
          <div class="mb-3">
            <label for="uplaodDocumentDescription" class="form-label fw-bold">Document Description</label>
            <textarea class="form-control" id="uplaodDocumentDescription" rows="3" placeholder="Enter document description"></textarea>
             <span id="uplaodDocumentDescriptionValidation" class="hide error-text">Document Description cannot be empty</span>
          </div>

          <!-- File Upload -->
          <div class="mb-3">
            <label for="uploadFile" class="form-label fw-bold">Choose File</label>
            <input type="file" class="form-control" id="newUploadFile" required>
            <span id="newUploadFileValidation" class="hide error-text">Please select a file</span>
          </div>

        </form>
      </div>

      <!-- Modal Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-success" id="confirmUploadButton">Upload</button>
      </div>

    </div>
  </div>
</div>

<!-- File(Folder) Commenting -->

<div class="modal fade" id="folderCommentModal" tabindex="-1" aria-labelledby="folderCommentModalLabel" aria-hidden="true" style="display:none;">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">

      <!-- Modal Header -->
      <div class="modal-header">
        <h5 class="modal-title" id="folderCommentModalLabel">File Comments</h5>
        <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <!-- Modal Body -->
      <div class="modal-body" id="commentBody">
        <!-- Existing Comments -->
        <div id="existingComments" style="max-height: 300px; overflow-y: auto; border: 1px solid #ddd; padding: 10px; margin-bottom: 15px;">
          <!-- Comments will be dynamically loaded here -->
          <!-- Example Comment -->
          <!--
          <div class="comment mb-2 p-2 border rounded">
            <strong>John Doe</strong> <small class="text-muted">17-10-2025 12:00</small>
            <p>This folder needs approval.</p>
          </div>
          -->
        </div>

        <!-- Add New Comment -->
        <div>
          <textarea id="newFolderComment" class="form-control" rows="3" placeholder="Write your comment..."></textarea>
         <ul id="userSuggestions" style="display:none;"></ul>
          <button type="button" class="btn btn-primary mt-2" id="confirmAddCommentButton">Add Comment</button>
        </div>
      </div>

      <!-- Modal Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
      </div>

    </div>
  </div>
</div>

<!-- Check-In Document Modal -->
<div class="modal fade" id="checkInDocumentModal" tabindex="-1" aria-labelledby="checkInDocumentModalLabel" aria-hidden="true" style="display: none;">
  <div class="modal-dialog modal-md">
    <div class="modal-content">

      <!-- Modal Header -->
      <div class="modal-header">
        <h5 class="modal-title" id="checkInDocumentModalLabel">Describe Your Changes</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <!-- Modal Body -->
      <div class="modal-body">
        <form id="checkInDocumentForm">
          <!-- Version Type -->
          <div class="mb-3">
            <label class="form-label fw-bold">Select whether this is a major or minor version:</label>
            <div class="form-check">
              <input class="form-check-input" type="radio" name="versionType" id="majorVersion" value="major" checked>
              <label class="form-check-label" for="majorVersion">
                Major Version
              </label>
            </div>
            <div class="form-check">
              <input class="form-check-input" type="radio" name="versionType" id="minorVersion" value="minor">
              <label class="form-check-label" for="minorVersion">
                Minor Version
              </label>
            </div>
            <div class="form-check">
              <input class="form-check-input" type="radio" name="versionType" id="keepCurrentVersion" value="keepCurrent">
              <label class="form-check-label" for="keepCurrentVersion">
                Keep Current Version Number
              </label>
            </div>
          </div>

          <!-- Version Notes -->
          <div class="mb-3">
            <label for="versionNotes" class="form-label fw-bold">Version Notes</label>
            <textarea id="versionNotes" name="versionNotes" class="form-control" rows="3" placeholder="Enter version notes..."></textarea>
          </div>
        </form>
      </div>

      <!-- Modal Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-primary" id="saveCheckInBtn">Save</button>
      </div>

    </div>
  </div>
</div>



<script>


document.addEventListener('DOMContentLoaded', function() {
    // Step navigation
    const steps = document.querySelectorAll('.step');
    const stepContents = document.querySelectorAll('.step-content');
    const nextButtons = document.querySelectorAll('.next-step');
    const prevButtons = document.querySelectorAll('.prev-step');
    
    // File upload functionality
    const dropZone = document.getElementById('dropZone');
    const fileInput = document.getElementById('fileInput');
    const uploadedFiles = document.getElementById('uploadedFiles');
    const addDocumentBtn = document.getElementById('addDocumentBtn');
    const uploadBtn = dropZone.querySelector('.upload-btn');
    
    // Form submission
    const submitBtn = document.getElementById('submitForm');
    const successModal = document.getElementById('successModal');
    const viewFilesBtn = document.getElementById('viewFilesBtn'); 
    const refreshBtn = document.getElementById('refreshBtn'); 
    
    const selectedFileName = document.getElementById('selectedFileName');

    fileInput.addEventListener('change', function(e) {
        if (e.target.files.length > 0) {
            const file = e.target.files[0];
            selectedFileName.textContent =  file.name;
            selectedFileName.style.color = "#4caf50"; // optional styling
            selectedFileName.style.marginTop = "10px";
            selectedFileName.style.fontWeight = "bold";
        } else {
            selectedFileName.textContent = "";
        }
    });

    
    // Initialize
    let currentStep = 1;
    let uploadedFileList = [];
    
    // Step navigation
    function goToStep(step) {
        // Update step indicators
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
            if (content.id === `step${step}`) {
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
    
   /*  nextButtons.forEach(button => {
        button.addEventListener('click', function() {
            const nextStep = parseInt(this.dataset.next);
            goToStep(nextStep);
        });
    });
     */
    prevButtons.forEach(button => {
        button.addEventListener('click', function() {
            const prevStep = parseInt(this.dataset.prev);
            goToStep(prevStep);
        });
    });
    
    // File upload functionality
    uploadBtn.addEventListener('click', function() {
        fileInput.click();
    });
    
    /*
    fileInput.addEventListener('change', function(e) {
        handleFiles(e.target.files);
    });
     */
     
    
    dropZone.addEventListener('dragover', function(e) {
        e.preventDefault();
        dropZone.style.borderColor = 'var(--accent)';
        dropZone.style.backgroundColor = 'rgba(255, 255, 255, 0.1)';
    });
    
    dropZone.addEventListener('dragleave', function() {
        dropZone.style.borderColor = 'rgba(255, 255, 255, 0.3)';
        dropZone.style.backgroundColor = 'rgba(255, 255, 255, 0.05)';
    });
    
  /*   dropZone.addEventListener('drop', function(e) {
        e.preventDefault();
        dropZone.style.borderColor = 'rgba(255, 255, 255, 0.3)';
        dropZone.style.backgroundColor = 'rgba(255, 255, 255, 0.05)';
        
        if (e.dataTransfer.files.length) {
            handleFiles(e.dataTransfer.files);
        }
    }); */
    
    
    // Form submission
    submitBtn.addEventListener('click', function() {
        successModal.classList.add('active');
    });
    
    viewFilesBtn.addEventListener('click', function() {
    	location.reload();
    }); 
    refreshBtn.addEventListener('click', function() {
    	window.location.href = '/admin';
    }); 
    // Prevent modal close on outside click
    $('#successModal').modal({
        backdrop: 'static',
        keyboard: false
    });
    
    // Update review section
    function updateReviewSection() {
        document.getElementById('reviewFileName').textContent = document.getElementById('fileName').value || '-';
        document.getElementById('reviewFileDescription').textContent = document.getElementById('fileDescription').value || '-';
        document.getElementById('reviewRelatedTo').textContent = document.getElementById('relatedTo').options[document.getElementById('relatedTo').selectedIndex].text || '-';
        document.getElementById('reviewFileType').textContent =  document.getElementById('fileType').value || '-';
        document.getElementById('reviewApproverDepartment').textContent = document.getElementById('final-approved-dept').options[document.getElementById('final-approved-dept').selectedIndex].text || '-';
        document.getElementById('reviewApproverName').textContent = document.getElementById('final-approved-name').options[document.getElementById('final-approved-name').selectedIndex].text || '-';
    }
    
 
});

</script>

<%} %>




