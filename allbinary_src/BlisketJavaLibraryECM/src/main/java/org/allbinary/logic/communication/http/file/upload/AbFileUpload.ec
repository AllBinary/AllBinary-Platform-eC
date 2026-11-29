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
import "FileUpload"
import "FileItemFactory"
import "ServletRequestContext"
import "FileItemIterator"
import "HttpServletRequest"
import "FileUploadException"
import "IOException"

public class AbFileUpload : FileUpload
{
public:
   AbFileUpload jinit_AbFileUpload_1(FileItemFactory fileItemFactory)
   {
      {
        jinit_FileUpload_1(fileItemFactory);
      }
      return this;
   }
   virtual FileItemIterator getItemIterator(HttpServletRequest request)
   {
        return FileUpload::getItemIterator((ServletRequestContext { }).jinit_ServletRequestContext_1(request));
   }
};


void AbFileUpload_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


