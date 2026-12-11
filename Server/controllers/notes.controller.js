// import { createNotesService, deleteNotes, getNotes, getNotesById, getNotesByTopicId, getNotesData, updateNotesLayout } from "../services/notes.service.js";
// import { uploadFile } from "../utils/cloudinary.js";

// // export const createNotes = async (req, res) => {

// //   try {

// //     const note = await createNotesService(req.body);

// //     return res.status(201).json({
// //       success: true,
// //       data: note
// //     });

// //   } catch (error) {

// //     console.log(error);

// //     return res.status(500).json({
// //       success: false,
// //       message: "Failed to create note"
// //     });
// //   }
// // };

// export const createNotes = async (req, res) => {
//   try {
//     console.log("CREATE NOTES API STARTED");

//     console.log("BODY:", req.body);
//     console.log("FILES:", req.files);

//     const {
//       title,
//       topicid,
//       status,
//       subtitle,
//       content,
//       images,
//       contentOrder,
//     } = req.body;

//     // Required fields
//     if (!title || !topicid) {
//       return res.status(400).json({
//         success: false,
//         message: "Title and topicid are required",
//       });
//     }

//     // Parse arrays
//     let subtitles = [];
//     let contents = [];
//     let imageList = [];
//     let order = [];

//     try {
//       subtitles = subtitle
//         ? typeof subtitle === "string"
//           ? JSON.parse(subtitle)
//           : subtitle
//         : [];

//       contents = content
//         ? typeof content === "string"
//           ? JSON.parse(content)
//           : content
//         : [];

//       imageList = images
//         ? typeof images === "string"
//           ? JSON.parse(images)
//           : images
//         : [];

//       order = contentOrder
//         ? typeof contentOrder === "string"
//           ? JSON.parse(contentOrder)
//           : contentOrder
//         : [];
//     } catch (error) {
//       return res.status(400).json({
//         success: false,
//         message:
//           "Invalid JSON format in subtitle, content, images or contentOrder",
//       });
//     }

//     // Validate arrays
//     if (!Array.isArray(subtitles)) {
//       return res.status(400).json({
//         success: false,
//         message: "subtitle must be an array",
//       });
//     }

//     if (!Array.isArray(contents)) {
//       return res.status(400).json({
//         success: false,
//         message: "content must be an array",
//       });
//     }

//     if (!Array.isArray(imageList)) {
//       return res.status(400).json({
//         success: false,
//         message: "images must be an array",
//       });
//     }

//     if (!Array.isArray(order)) {
//       return res.status(400).json({
//         success: false,
//         message: "contentOrder must be an array",
//       });
//     }

//     // Upload local images
//     let fileIndex = 0;

//     for (const image of imageList) {
//       if (!image.value && req.files && req.files[fileIndex]) {
//         const uploadedUrl = await uploadFile(req.files[fileIndex]);

//         image.value = uploadedUrl;

//         fileIndex++;
//       }
//     }

//     // Final image data
//     const imageData = imageList.map((image) => ({
//       id: image.id,
//       value: image.value,
//     }));

//     // Final content order
//     const finalOrder = order.map((item) => ({
//       id: item.id,
//       type: item.type,
//     }));

//     // Create note
//     const note = await createNotesService({
//       title,
//       subtitle: subtitles,
//       content: contents,
//       images: imageData,
//       contentOrder: finalOrder,
//       topicid: Number(topicid),
//       status: status?.toLowerCase() || "active",
//     });

//     return res.status(201).json({
//       success: true,
//       message: "Note created successfully",
//       data: note,
//     });
//   } catch (error) {
//     console.error("CREATE NOTES ERROR:", error);

//     return res.status(500).json({
//       success: false,
//       message: error.message || "Failed to create note",
//     });
//   }
// };

// // export const createNotes = async (req, res) => {
// //   try {
// //     console.log("CREATE NOTES API STARTED");

// //     console.log("BODY:", req.body);
// //     console.log("FILES:", req.files);

// //     const {
// //       title,
// //       subtitle,
// //       content,
// //       topicid,
// //       status,
// //     } = req.body;

// //     if (!title || !content || !topicid) {
// //       return res.status(400).json({
// //         success: false,
// //         message: "Title, content and topicid are required",
// //       });
// //     }

// //     let imageUrls = [];

// //     // Multiple images upload
// //     if (req.files && req.files.length > 0) {
// //       imageUrls = await Promise.all(
// //         req.files.map(async (file) => {
// //           return await uploadFile(file);
// //         })
// //       );
// //     }

// //     const note = await createNotesService({
// //       title,
// //       subtitle,
// //       content,
// //       images: imageUrls,
// //       topicid: Number(topicid),
// //       status: status?.toLowerCase() || "active",
// //     });

// //     return res.status(201).json({
// //       success: true,
// //       data: note,
// //     });
// //   } catch (error) {
// //     console.error("CREATE NOTES ERROR:", error);

// //     return res.status(500).json({
// //       success: false,
// //       message: error.message || "Failed to create note",
// //     });
// //   }
// // };

// // get notes

// export const getNotesList = async(req, res) =>{
//   try {
//     const notesList = await getNotes();

//     return res.status(200).json({
//       success:true,
//       data: notesList
//     });
//   } catch (error) {
//     return res.status(500).json({
//       success: false,
//       message: error.message
//     });
//   }
// }

// export const getNotesListData = async(req, res) =>{
//   try {
//     const notesList = await getNotesData();

//     return res.status(200).json({
//       success:true,
//       data: notesList
//     });
//   } catch (error) {
//     return res.status(500).json({
//       success: false,
//       message: error.message
//     });
//   }
// }

// export const getNoteDetailsById = async (req,res)=>{
//   try {
//     const {notesId} = req.params;

//     const notesDetails = await getNotesById(notesId);

//     return res.status(200).json({
//       success:true,
//       data: notesDetails
//     });
//   } catch (error) {
//     return res.status(500).json({
//       success: false,
//       message: error.message
//     });
//   }
// }

// export const getNotesByTopic = async(req, res) =>{
//   try {

//     const {topicId} = req.params;

//     const notesListByTopic = await getNotesByTopicId(topicId);

//     return res.status(200).json({
//       success:true,
//       data: notesListByTopic
//     });
//   } catch (error) {
//     return res.status(500).json({
//       success: false,
//       message: error.message
//     });
//   }
// }

// export const deleteNotesById = async(req, res) =>{
//   try {
//     const notesId = req.params.notesId;
//     const removeNotes = await deleteNotes(notesId)
    
//     return res.status(200).json({
//       success:true,
//       data: removeNotes
//     });

//   } catch (error) {
//     return res.status(500).json({
//       success: false,
//       message: error.message
//     });
//   }
// }


// // Update Notes Layout
// export const updateNotesLayoutById = async (req, res) => {
//   try {
//     const { notesId } = req.params;
//     const { layout } = req.body;

//     console.log("UPDATE NOTES LAYOUT API STARTED");
//     console.log("NOTE ID:", notesId);
//     console.log("LAYOUT:", layout);

//     // Check note ID
//     if (!notesId) {
//       return res.status(400).json({
//         success: false,
//         message: "notesId is required",
//       });
//     }

//     // Check layout
//     if (!layout) {
//       return res.status(400).json({
//         success: false,
//         message: "layout is required",
//       });
//     }

//     // Layout must be object
//     if (typeof layout !== "object" || Array.isArray(layout)) {
//       return res.status(400).json({
//         success: false,
//         message: "layout must be a valid object",
//       });
//     }

//     // Update layout
//     const updatedNote = await updateNotesLayout(
//       notesId,
//       layout
//     );

//     // bhavesh@gmail.com suthar
//     // bhavesh
//     if (!updatedNote) {
//       return res.status(404).json({
//         success: false,
//         message: "Note not found",
//       });
//     }

//     return res.status(200).json({
//       success: true,
//       message: "Note layout updated successfully",
//       data: updatedNote,
//     });

//   } catch (error) {
//     console.error("UPDATE NOTES LAYOUT ERROR:", error);

//     return res.status(500).json({
//       success: false,
//       message: error.message || "Failed to update note layout",
//     });
//   }
// };











import {
  createNotesService,
  deleteNotes,
  getNotes,
  getNotesById,
  getNotesByTopicId,
  getNotesData,
  updateNotesLayout,
  updateNotesService,
  updateNoteStatusService,
} from "../services/notes.service.js";

import { uploadFile } from "../utils/cloudinary.js";

// ======================================================
// CREATE NOTE
// ======================================================

export const createNotes = async (req, res) => {
  try {
    console.log("CREATE NOTES API STARTED");

    console.log("USER:", req.user);
    console.log("BODY:", req.body);
    console.log("FILES:", req.files);

    const {
      title,
      topicid,
      status,
      subtitle,
      content,
      images,
      contentOrder,
    } = req.body;

    // --------------------------------------------------
    // Check logged-in user
    // --------------------------------------------------

    if (!req.user || !req.user.id) {
      return res.status(401).json({
        success: false,
        message: "Unauthorized user",
      });
    }

    const userId = req.user.id;

    // --------------------------------------------------
    // Required fields
    // --------------------------------------------------

    if (!title || !topicid) {
      return res.status(400).json({
        success: false,
        message: "Title and topicid are required",
      });
    }

    // --------------------------------------------------
    // Parse arrays
    // --------------------------------------------------

    let subtitles = [];
    let contents = [];
    let imageList = [];
    let order = [];

    try {
      subtitles = subtitle
        ? typeof subtitle === "string"
          ? JSON.parse(subtitle)
          : subtitle
        : [];

      contents = content
        ? typeof content === "string"
          ? JSON.parse(content)
          : content
        : [];

      imageList = images
        ? typeof images === "string"
          ? JSON.parse(images)
          : images
        : [];

      order = contentOrder
        ? typeof contentOrder === "string"
          ? JSON.parse(contentOrder)
          : contentOrder
        : [];
    } catch (error) {
      return res.status(400).json({
        success: false,
        message:
          "Invalid JSON format in subtitle, content, images or contentOrder",
      });
    }

    // --------------------------------------------------
    // Validate arrays
    // --------------------------------------------------

    if (!Array.isArray(subtitles)) {
      return res.status(400).json({
        success: false,
        message: "subtitle must be an array",
      });
    }

    if (!Array.isArray(contents)) {
      return res.status(400).json({
        success: false,
        message: "content must be an array",
      });
    }

    if (!Array.isArray(imageList)) {
      return res.status(400).json({
        success: false,
        message: "images must be an array",
      });
    }

    if (!Array.isArray(order)) {
      return res.status(400).json({
        success: false,
        message: "contentOrder must be an array",
      });
    }

    // --------------------------------------------------
    // Upload local images
    // --------------------------------------------------

    let fileIndex = 0;

    for (const image of imageList) {
      if (!image.value && req.files && req.files[fileIndex]) {
        const uploadedUrl = await uploadFile(req.files[fileIndex]);

        image.value = uploadedUrl;

        fileIndex++;
      }
    }

    // --------------------------------------------------
    // Final image data
    // --------------------------------------------------

    const imageData = imageList.map((image) => ({
      id: image.id,
      value: image.value,
    }));

    // --------------------------------------------------
    // Final content order
    // --------------------------------------------------

    const finalOrder = order.map((item) => ({
      id: item.id,
      type: item.type,
    }));

    // --------------------------------------------------
    // Create note
    // --------------------------------------------------

    const note = await createNotesService({
      title,
      subtitle: subtitles,
      content: contents,
      images: imageData,
      contentOrder: finalOrder,
      topicid: Number(topicid),
      status: status?.toLowerCase() || "active",

      // IMPORTANT
      // User ID comes from JWT
      userId,
    });

    return res.status(201).json({
      success: true,
      message: "Note created successfully",
      data: note,
    });

  } catch (error) {
    console.error("CREATE NOTES ERROR:", error);

    return res.status(500).json({
      success: false,
      message: error.message || "Failed to create note",
    });
  }
};


// ======================================================
// GET NOTES LIST
// ======================================================

export const getNotesList = async (req, res) => {
  try {

    if (!req.user || !req.user.id) {
      return res.status(401).json({
        success: false,
        message: "Unauthorized user",
      });
    }

    const userId = req.user.id;

    const notesList = await getNotes(userId);

    return res.status(200).json({
      success: true,
      data: notesList,
    });

  } catch (error) {

    console.error("GET NOTES ERROR:", error);

    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};


// ======================================================
// GET NOTES DATA
// ======================================================

export const getNotesListData = async (req, res) => {
  try {

    if (!req.user || !req.user.id) {
      return res.status(401).json({
        success: false,
        message: "Unauthorized user",
      });
    }

    const userId = req.user.id;

    const notesList = await getNotesData(userId);

    return res.status(200).json({
      success: true,
      data: notesList,
    });

  } catch (error) {

    console.error("GET NOTES DATA ERROR:", error);

    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};


// ======================================================
// GET NOTE DETAILS BY ID
// ======================================================

export const getNoteDetailsById = async (req, res) => {
  try {

    if (!req.user || !req.user.id) {
      return res.status(401).json({
        success: false,
        message: "Unauthorized user",
      });
    }

    const { notesId } = req.params;

    if (!notesId) {
      return res.status(400).json({
        success: false,
        message: "notesId is required",
      });
    }

    const userId = req.user.id;

    const notesDetails = await getNotesById(
      notesId,
      userId
    );

    if (!notesDetails || notesDetails.length === 0) {
      return res.status(404).json({
        success: false,
        message: "Note not found",
      });
    }

    return res.status(200).json({
      success: true,
      data: notesDetails[0],
    });

  } catch (error) {

    console.error("GET NOTE BY ID ERROR:", error);

    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};


// ======================================================
// GET NOTES BY TOPIC
// ======================================================

export const getNotesByTopic = async (req, res) => {
  try {

    if (!req.user || !req.user.id) {
      return res.status(401).json({
        success: false,
        message: "Unauthorized user",
      });
    }

    const { topicId } = req.params;

    if (!topicId) {
      return res.status(400).json({
        success: false,
        message: "topicId is required",
      });
    }

    const userId = req.user.id;

    const notesListByTopic = await getNotesByTopicId(
      topicId,
      userId
    );

    return res.status(200).json({
      success: true,
      data: notesListByTopic,
    });

  } catch (error) {

    console.error("GET NOTES BY TOPIC ERROR:", error);

    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};


// ======================================================
// DELETE NOTE
// ======================================================

export const deleteNotesById = async (req, res) => {
  try {

    if (!req.user || !req.user.id) {
      return res.status(401).json({
        success: false,
        message: "Unauthorized user",
      });
    }

    const { notesId } = req.params;

    if (!notesId) {
      return res.status(400).json({
        success: false,
        message: "notesId is required",
      });
    }

    const userId = req.user.id;

    const removeNotes = await deleteNotes(
      notesId,
      userId
    );

    if (!removeNotes) {
      return res.status(404).json({
        success: false,
        message: "Note not found or unauthorized",
      });
    }

    return res.status(200).json({
      success: true,
      message: "Note deleted successfully",
      data: removeNotes,
    });

  } catch (error) {

    console.error("DELETE NOTES ERROR:", error);

    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};


// ======================================================
// UPDATE NOTE LAYOUT
// ======================================================

export const updateNotesLayoutById = async (req, res) => {
  try {

    console.log("UPDATE NOTES LAYOUT API STARTED");

    if (!req.user || !req.user.id) {
      return res.status(401).json({
        success: false,
        message: "Unauthorized user",
      });
    }

    const { notesId } = req.params;
    const { layout } = req.body;

    console.log("USER ID:", req.user.id);
    console.log("NOTE ID:", notesId);
    console.log("LAYOUT:", layout);

    // --------------------------------------------------
    // Check note ID
    // --------------------------------------------------

    if (!notesId) {
      return res.status(400).json({
        success: false,
        message: "notesId is required",
      });
    }

    // --------------------------------------------------
    // Check layout
    // --------------------------------------------------

    if (!layout) {
      return res.status(400).json({
        success: false,
        message: "layout is required",
      });
    }

    // --------------------------------------------------
    // Layout must be object
    // --------------------------------------------------

    if (
      typeof layout !== "object" ||
      Array.isArray(layout)
    ) {
      return res.status(400).json({
        success: false,
        message: "layout must be a valid object",
      });
    }

    const userId = req.user.id;

    // --------------------------------------------------
    // Update layout
    // --------------------------------------------------

    const updatedNote = await updateNotesLayout(
      notesId,
      layout,
      userId
    );

    if (!updatedNote) {
      return res.status(404).json({
        success: false,
        message: "Note not found or unauthorized",
      });
    }

    return res.status(200).json({
      success: true,
      message: "Note layout updated successfully",
      data: updatedNote,
    });

  } catch (error) {

    console.error(
      "UPDATE NOTES LAYOUT ERROR:",
      error
    );

    return res.status(500).json({
      success: false,
      message:
        error.message ||
        "Failed to update note layout",
    });
  }
};



// ============================================
// UPDATE NOTE STATUS
// ============================================

export const updateNoteStatus = async (req, res) => {
  try {
    const { noteId } = req.params;

    const {
      is_pinned,
      is_favorite,
      is_archived,
      status,
    } = req.body;

    const userId = req.user.id;

    // Validate boolean values
    if (
      typeof is_pinned !== "boolean" ||
      typeof is_favorite !== "boolean" ||
      typeof is_archived !== "boolean"
    ) {
      return res.status(400).json({
        success: false,
        message: "Invalid note status values",
      });
    }

    // Validate active / inactive
    if (!["active", "inactive"].includes(status)) {
      return res.status(400).json({
        success: false,
        message: "Status must be active or inactive",
      });
    }

    const updatedNote = await updateNoteStatusService(
      noteId,
      userId,
      {
        is_pinned,
        is_favorite,
        is_archived,
        status,
      }
    );

    if (!updatedNote) {
      return res.status(404).json({
        success: false,
        message: "Note not found",
      });
    }

    return res.status(200).json({
      success: true,
      message: "Note status updated successfully",
      data: updatedNote,
    });

  } catch (error) {
    console.error("UPDATE NOTE STATUS ERROR:", error);

    return res.status(500).json({
      success: false,
      message: "Internal server error",
    });
  }
};




// ======================================================
// UPDATE FULL NOTE
// ======================================================

export const updateNotesById = async (req, res) => {
  try {
    console.log("UPDATE NOTE API STARTED");

    // Check logged-in user
    if (!req.user || !req.user.id) {
      return res.status(401).json({
        success: false,
        message: "Unauthorized user",
      });
    }

    const { notesId } = req.params;
    const userId = req.user.id;

    const {
      title,
      topicid,
      subtitle,
      content,
      images,
      contentOrder,
    } = req.body;

    console.log("NOTE ID:", notesId);
    console.log("USER ID:", userId);
    console.log("BODY:", req.body);
    console.log("FILES:", req.files);

    // --------------------------------------------------
    // Validate required fields
    // --------------------------------------------------

    if (!notesId || !Number.isInteger(Number(notesId))) {
      return res.status(400).json({
        success: false,
        message: "Valid notesId is required",
      });
    }

    if (!title || !title.trim()) {
      return res.status(400).json({
        success: false,
        message: "Title is required",
      });
    }

    if (
      !topicid ||
      !Number.isInteger(Number(topicid)) ||
      Number(topicid) <= 0
    ) {
      return res.status(400).json({
        success: false,
        message: "Valid topicid is required",
      });
    }

    // --------------------------------------------------
    // Parse JSON fields
    // --------------------------------------------------

    const parseJsonField = (value, fieldName) => {
      if (typeof value === "string") {
        try {
          return JSON.parse(value);
        } catch {
          throw new Error(`Invalid JSON format in ${fieldName}`);
        }
      }

      return value;
    };

    let subtitles;
    let contents;
    let imageList;
    let order;

    try {
      subtitles = parseJsonField(subtitle, "subtitle");
      contents = parseJsonField(content, "content");
      imageList = parseJsonField(images, "images");
      order = parseJsonField(contentOrder, "contentOrder");
    } catch (error) {
      return res.status(400).json({
        success: false,
        message: error.message,
      });
    }

    // --------------------------------------------------
    // Validate arrays
    // --------------------------------------------------

    if (!Array.isArray(subtitles)) {
      return res.status(400).json({
        success: false,
        message: "subtitle must be an array",
      });
    }

    if (!Array.isArray(contents)) {
      return res.status(400).json({
        success: false,
        message: "content must be an array",
      });
    }

    if (!Array.isArray(imageList)) {
      return res.status(400).json({
        success: false,
        message: "images must be an array",
      });
    }

    if (!Array.isArray(order)) {
      return res.status(400).json({
        success: false,
        message: "contentOrder must be an array",
      });
    }

    // --------------------------------------------------
    // Upload new images
    // --------------------------------------------------

    const files = req.files || [];
    let fileIndex = 0;

    const imageData = [];

    for (const image of imageList) {
      if (!image || typeof image !== "object") {
        return res.status(400).json({
          success: false,
          message: "Invalid image data",
        });
      }

      let imageValue = image.value;

      // New local image: upload to Cloudinary
      if (!imageValue) {
        const file = files[fileIndex];

        if (!file) {
          return res.status(400).json({
            success: false,
            message: "Image file is missing for a new image",
          });
        }

        imageValue = await uploadFile(file);
        fileIndex++;
      }

      // Preserve additional image metadata
      imageData.push({
        ...image,
        value: imageValue,
      });
    }

    // Check unused uploaded files
    if (fileIndex !== files.length) {
      return res.status(400).json({
        success: false,
        message: "Some uploaded image files are not mapped to images",
      });
    }

    // --------------------------------------------------
    // Preserve contentOrder structure
    // --------------------------------------------------

    const finalOrder = order;

    // --------------------------------------------------
    // Update note
    // --------------------------------------------------

    const updatedNote = await updateNotesService(
      Number(notesId),
      userId,
      {
        title: title.trim(),
        subtitle: subtitles,
        content: contents,
        images: imageData,
        contentOrder: finalOrder,
        topicid: Number(topicid),
      }
    );

    if (!updatedNote) {
      return res.status(404).json({
        success: false,
        message: "Note not found or unauthorized",
      });
    }

    return res.status(200).json({
      success: true,
      message: "Note updated successfully",
      data: updatedNote,
    });

  } catch (error) {
    console.error("UPDATE NOTES ERROR:", error);

    return res.status(500).json({
      success: false,
      message: error.message || "Failed to update note",
    });
  }
};