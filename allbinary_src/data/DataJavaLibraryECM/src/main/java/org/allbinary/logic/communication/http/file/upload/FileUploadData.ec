/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.file.upload
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class FileUploadData : JObject
{
public:
   JString FILE_;
   JString UPLOAD_TO_FILE_PATH;
   JString FILE_DATA;

   void jfields_FileUploadData()
   {
    this.FILE_ = JR_lit("download_file_permissions.xml");
    this.UPLOAD_TO_FILE_PATH = JR_lit("FILE_UPLOAD_UPLOAD_TO_FILE_PATH");
    this.FILE_DATA = JR_lit("FILE_UPLOAD_FILE_DATA");
   }

   FileUploadData jinit_FileUploadData_0()
   {
      jinit_JObject_0();
      jfields_FileUploadData();
      return this;
   }
};

FileUploadData FileUploadData_instance;

void FileUploadData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileUploadData_instance = (FileUploadData { }).jinit_FileUploadData_0();
}

FileUploadData FileUploadData_getInstance()
{
        return (FileUploadData_jclinit(), FileUploadData_instance);
}


