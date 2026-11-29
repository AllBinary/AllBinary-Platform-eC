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
// package org.allbinary.media.image.filter
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FileFilter"
import "File"

//TWB - replace with file visitor version
public class ImageFileFilter : JObject
{
public:

   ImageFileFilter jinit_ImageFileFilter_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual bool accept(File f)
   {
      JString jtemp1;
        JString s;
        int i;
        if (f.isDirectory()) {
            return true;
        }
        s = f.getName();
        i = s.lastIndexOfChar_1(((uint16) '.'));
        if (i > 0 && i < s.length() - 1) {
            JString ext;
            jtemp1 = s.substring_1(i + 1);
            ext = jtemp1.toLowerCase();
            if (JR_equals(ext, JR_lit("jpg")) || JR_equals(ext, JR_lit("jpeg"))) {
                return true;
            }
        }
        return false;
   }
   virtual JString getDescription()
   {
        return JR_lit("Accepts .jpg and .jpeg files");
   }
};


void ImageFileFilter_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


