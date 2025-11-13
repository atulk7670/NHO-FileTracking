package com.nho.fileTracking.dashboard.web.portlet;

import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.dashboard.web.constants.ComNhoFileTrackingDashboardWebPortletKeys;

import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComNhoFileTrackingDashboardWebPortletKeys.COMNHOFILETRACKINGDASHBOARDWEB,
                "mvc.command.name=get/dashboard/data"
        },
        service = MVCResourceCommand.class
)
public class GetDashboardDataResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
        long groupId = themeDisplay.getScopeGroupId();
        long userId = themeDisplay.getUserId();
        boolean isNhoAdmin = false;

        try {
            Role nhoAdminRole = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), "NHO Admin");
            isNhoAdmin = UserLocalServiceUtil.hasRoleUser(nhoAdminRole.getRoleId(), userId);
        } catch (Exception e) {
        }

        try {
        	Map<String, Integer> createdByCodeCounts = getCreatedByCodeFilesCount(groupId, userId, isNhoAdmin);
            int totalApprovedFiles = getApprovedFilesCount(groupId, userId, isNhoAdmin);
            int totalPendingFiles = getPendingFilesCount(groupId, userId, isNhoAdmin);
            int totalRejectFiles = getRejectFilesCount(groupId, userId, isNhoAdmin);
            int totalDocuments = getTotalDocumentsCount(groupId, userId, isNhoAdmin);
            JSONObject latestFileActivity = getLatestFileActivity(groupId, userId, isNhoAdmin);
            int nhoUserCount = getNhoUserCount(themeDisplay.getCompanyId());
            int totalReturnForCorrectionRejectedDocs = getRejectedDocsInReturnForCorrectionFolders(groupId, isNhoAdmin, userId);





            JSONObject responseObj = JSONFactoryUtil.createJSONObject();
        	responseObj.put("totalCreatedByCodeFiles", createdByCodeCounts.get("total"));
        	responseObj.put("highPriorityCount", createdByCodeCounts.get("high"));
        	responseObj.put("mediumPriorityCount", createdByCodeCounts.get("medium"));
        	responseObj.put("lowPriorityCount", createdByCodeCounts.get("low"));
            responseObj.put("totalApprovedFiles", totalApprovedFiles);
            responseObj.put("totalPendingFiles", totalPendingFiles);
            responseObj.put("totalRejectFiles", totalRejectFiles);
            responseObj.put("totalDocuments", totalDocuments);
            responseObj.put("latestFileActivity", latestFileActivity);
            responseObj.put("nhoUserCount", nhoUserCount);
            responseObj.put("returnForCorrectionRejectedDocs", totalReturnForCorrectionRejectedDocs);

            resourceResponse.setContentType("application/json");
            PrintWriter writer = resourceResponse.getWriter();
            writer.write(responseObj.toString());
            writer.flush();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    private boolean isFolderRelevantToUser(DLFolder folder, long userId, boolean isNhoAdmin) {
        if (isNhoAdmin) return true;

        try {
            ExpandoBridge expandoBridge = folder.getExpandoBridge();
            String assignedUserIdStr = (String) expandoBridge.getAttribute("assignedUserId");
            long assignedUserId = 0;
            if (assignedUserIdStr != null && !assignedUserIdStr.trim().isEmpty()) {
                assignedUserId = Long.parseLong(assignedUserIdStr);
            }
            return (folder.getUserId() == userId || assignedUserId == userId);
        } catch (Exception e) {
            return false;
        }
    }

    private Map<String, Integer> getCreatedByCodeFilesCount(long groupId, long userId, boolean isNhoAdmin) {
        Map<String, Integer> counts = new HashMap<>();
        counts.put("total", 0);
        counts.put("high", 0);
        counts.put("medium", 0);
        counts.put("low", 0);

        try {
            List<DLFolder> folderList = DLFolderLocalServiceUtil.getDLFolders(-1, -1);

            for (DLFolder folder : folderList) {
                if (folder.getGroupId() != groupId) continue;
                if (!isFolderRelevantToUser(folder, userId, isNhoAdmin)) continue;

                ExpandoBridge expandoBridge = folder.getExpandoBridge();
                Object createdByCodeVal = expandoBridge.getAttribute("createdByCode", false);

                if (createdByCodeVal != null && "true".equalsIgnoreCase(createdByCodeVal.toString())) {
                    counts.put("total", counts.get("total") + 1);

                    Object filePriorityVal = expandoBridge.getAttribute("filePriority", false);
                    if (filePriorityVal != null) {
                        String priority = filePriorityVal.toString().trim().toUpperCase();

                        switch (priority) {
                            case "HIGH":
                                counts.put("high", counts.get("high") + 1);
                                break;
                            case "MEDIUM":
                                counts.put("medium", counts.get("medium") + 1);
                                break;
                            case "LOW":
                                counts.put("low", counts.get("low") + 1);
                                break;
                        }
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return counts;
    }



    private int getApprovedFilesCount(long groupId, long userId, boolean isNhoAdmin) {
        return getCountByStatus(groupId, userId, isNhoAdmin, "Approved");
    }

    private int getPendingFilesCount(long groupId, long userId, boolean isNhoAdmin) {
        return getCountByStatus(groupId, userId, isNhoAdmin, "Pending");
    }

    private int getRejectFilesCount(long groupId, long userId, boolean isNhoAdmin) {
        return getCountByStatus(groupId, userId, isNhoAdmin, "Rejected");
    }

    private int getCountByStatus(long groupId, long userId, boolean isNhoAdmin, String statusToMatch) {
        int count = 0;
        try {
            List<DLFolder> folderList = DLFolderLocalServiceUtil.getDLFolders(-1, -1);
            for (DLFolder folder : folderList) {
                if (folder.getGroupId() != groupId) continue;
                if (!isFolderRelevantToUser(folder, userId, isNhoAdmin)) continue;

                ExpandoBridge expandoBridge = folder.getExpandoBridge();
                String createdByCode = String.valueOf(expandoBridge.getAttribute("createdByCode", false));
                String status = String.valueOf(expandoBridge.getAttribute("status", false));

                if ("true".equalsIgnoreCase(createdByCode) && statusToMatch.equalsIgnoreCase(status)) {
                    count++;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

    public int getTotalDocumentsCount(long groupId, long userId, boolean isNhoAdmin) {
        int totalCount = 0;
        try {
            List<DLFolder> folderList = DLFolderLocalServiceUtil.getDLFolders(-1, -1);

            for (DLFolder folder : folderList) {
                if (folder.getGroupId() != groupId) continue;
                if (!isFolderRelevantToUser(folder, userId, isNhoAdmin)) continue;

                String createdByCodeVal = getExpandoValue(folder, "createdByCode");
                boolean createdByCode = Boolean.parseBoolean(createdByCodeVal);

                if (createdByCode) {
                    int count = DLFileEntryLocalServiceUtil.getFileEntriesCount(groupId, folder.getFolderId());
                    totalCount += count;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return totalCount;
    }

    private String getExpandoValue(DLFolder folder, String columnName) {
        try {
            return com.liferay.expando.kernel.service.ExpandoValueLocalServiceUtil
                    .getData(folder.getCompanyId(), DLFolder.class.getName(),
                            "CUSTOM_FIELDS", columnName, folder.getFolderId(), StringPool.BLANK);
        } catch (Exception e) {
            return StringPool.BLANK;
        }
    }
    
    private JSONObject getLatestFileActivity(long groupId, long userId, boolean isNhoAdmin) {
        JSONObject latestActivity = JSONFactoryUtil.createJSONObject();

        try {
            List<DLFolder> folderList = DLFolderLocalServiceUtil.getDLFolders(-1, -1);
            DLFolder latestFolder = null;

            for (DLFolder folder : folderList) {
                if (folder.getGroupId() != groupId) continue;

                // If user is not admin, only consider folders assigned to them
                if (!isNhoAdmin) {
                    ExpandoBridge expandoBridge = folder.getExpandoBridge();
                    String assignedUserIdStr = (String) expandoBridge.getAttribute("assignedUserId");
                    if (assignedUserIdStr == null || assignedUserIdStr.trim().isEmpty()) continue;

                    long assignedUserId = 0;
                    try {
                        assignedUserId = Long.parseLong(assignedUserIdStr.trim());
                    } catch (NumberFormatException e) {
                        continue;
                    }

                    if (assignedUserId != userId) continue;
                }

                // Track the folder with latest create date
                if (latestFolder == null || folder.getCreateDate().after(latestFolder.getCreateDate())) {
                    latestFolder = folder;
                }
            }

            if (latestFolder != null) {
            	
            	 java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MMMM dd, yyyy hh:mm a");
                 String formattedDate = sdf.format(latestFolder.getCreateDate());
                // Folder Name
                latestActivity.put("folderName", latestFolder.getName());

                // Created Date
                latestActivity.put("createdDate", formattedDate);

                // Created By (User Full Name)
                String createdBy = UserLocalServiceUtil.getUser(latestFolder.getUserId()).getFullName();
                latestActivity.put("createdBy", createdBy);

                // Status from custom field
                String status = getExpandoValue(latestFolder, "status");
                latestActivity.put("status", status);
            } else {
                latestActivity.put("message", "No folder assigned to this user.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            latestActivity.put("error", e.getMessage());
        }

        return latestActivity;
    }

    private int getNhoUserCount(long companyId) {
        int count = 0;
        try {
            List<com.liferay.portal.kernel.model.User> userList =
                    UserLocalServiceUtil.getUsers(-1, -1);

            for (com.liferay.portal.kernel.model.User user : userList) {
                if (user.getCompanyId() != companyId) continue;

                ExpandoBridge expandoBridge = user.getExpandoBridge();
                Object userTypeVal = expandoBridge.getAttribute("User Type", false);

                if (userTypeVal != null && "NHO User".equalsIgnoreCase(userTypeVal.toString().trim())) {
                    count++;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }
    
    private int getRejectedDocsInReturnForCorrectionFolders(long groupId, boolean isNhoAdmin, long userId) {
        int rejectedCount = 0;

        try {
            // Get all folders in the site
            List<DLFolder> folderList = DLFolderLocalServiceUtil.getDLFolders(-1, -1);

            for (DLFolder folder : folderList) {
                if (folder.getGroupId() != groupId) continue;

                // Only include folders relevant to user (if not admin)
                if (!isFolderRelevantToUser(folder, userId, isNhoAdmin)) continue;

                // Check if folder status = "Return For Correction"
                ExpandoBridge folderExpando = folder.getExpandoBridge();
                Object statusVal = folderExpando.getAttribute("status", false);

                if (statusVal == null || !"Return For Correction".equalsIgnoreCase(statusVal.toString().trim())) {
                    continue;
                }

                // Folder matches — now find documents with status = "Rejected"
                List<com.liferay.document.library.kernel.model.DLFileEntry> fileEntries =
                        DLFileEntryLocalServiceUtil.getFileEntries(groupId, folder.getFolderId());

                for (com.liferay.document.library.kernel.model.DLFileEntry fileEntry : fileEntries) {
                    // Use the built-in workflow status (not expando)
                    int docStatus = fileEntry.getStatus();

                    // 4 = Denied (Rejected)
                    if (docStatus == com.liferay.portal.kernel.workflow.WorkflowConstants.STATUS_DENIED) {
                        rejectedCount++;
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rejectedCount;
    }




}
