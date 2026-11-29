/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Color"

public class ImageJ2SEUtil : JObject
{
public:
   Color TRANSPARENT_COLOR;

   void jfields_ImageJ2SEUtil()
   {
    this.TRANSPARENT_COLOR = (Color { }).jinit_Color_4(0, 0, 0, 0);
   }

   ImageJ2SEUtil jinit_ImageJ2SEUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageJ2SEUtil();
      return this;
   }
};

ImageJ2SEUtil ImageJ2SEUtil_instance;

void ImageJ2SEUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageJ2SEUtil_instance = (ImageJ2SEUtil { }).jinit_ImageJ2SEUtil_0();
}

ImageJ2SEUtil ImageJ2SEUtil_getInstance()
{
        return (ImageJ2SEUtil_jclinit(), ImageJ2SEUtil_instance);
}


