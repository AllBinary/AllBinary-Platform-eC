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
// package org.allbinary.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"

public class ImageTypeUtil : JObject
{
public:
   JString PNG;
   JString JPG;
   JString GIF;
   BasicArrayList list;

   void jfields_ImageTypeUtil()
   {
    this.PNG = JR_lit("png");
    this.JPG = JR_lit("jpg");
    this.GIF = JR_lit("gif");
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   ImageTypeUtil jinit_ImageTypeUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageTypeUtil();
      {
        this.list.add(this.JPG);
        this.list.add(this.GIF);
        this.list.add(this.PNG);
      }
      return this;
   }
   virtual bool isSupported(JString mediaFileType)
   {
        mediaFileType = mediaFileType.toLowerCase();
        { int index; for (index = this.list.size() - 1; index >= 0; index--) {
            JString name;
            name = ((JString)(this.list.objectArray[index]));
            if (mediaFileType.compareTo(name) == 0) {
                return true;
            }
        } }
        return false;
   }
};

ImageTypeUtil ImageTypeUtil_SINGLETON;

void ImageTypeUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageTypeUtil_SINGLETON = (ImageTypeUtil { }).jinit_ImageTypeUtil_0();
}

ImageTypeUtil ImageTypeUtil_getInstance()
{
        return (ImageTypeUtil_jclinit(), ImageTypeUtil_SINGLETON);
}


