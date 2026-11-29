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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Directory"
import "AbPath"
import "AbFile"
import "FileUtil"
import "ByteArrayInputStream"
import "FileItem"

public class LogoImageFileUtil : JObject
{
public:
   Directory directory;
   JString fileName;
   AbPath imageFileAbPath;

   void jfields_LogoImageFileUtil()
   {
    this.directory = Directory_getInstance();
   }
   LogoImageFileUtil jinit_LogoImageFileUtil_2(AbPath imageAbPath, JString imageFile)
   {
      jinit_JObject_0();
      jfields_LogoImageFileUtil();
      {
        this.fileName = imageFile;
        this.imageFileAbPath = imageAbPath;
      }
      return this;
   }
   virtual void saveFiles(FileItem fileItem)
   {
      FileUtil jtemp1;
        AbFile originalImageFile;
        if (this.fileName == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Image File Name Was Null")));
        }
        if (!this.directory.create_1_AbPath(this.imageFileAbPath)) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Unable to save file to non creatable directory")));
        }
        originalImageFile = AbFile_createAbFile(JR_concat(JR_ofString(this.imageFileAbPath.toString()), JR_ofString(this.fileName)));
        originalImageFile.createNewFile();
        jtemp1 = FileUtil_getInstance();
        jtemp1.write_2_InputStreamAbFile((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1(fileItem.get_()), originalImageFile);
   }
};


void LogoImageFileUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


