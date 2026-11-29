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
// package org.allbinary.graphics.opengles.renderer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "OpenGLESImage"
import "GL10"
import "Image"

public class AllBinaryRendererBase3 : JObject
{
public:
   BasicArrayList list;

   void jfields_AllBinaryRendererBase3()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   AllBinaryRendererBase3 jinit_AllBinaryRendererBase3_0()
   {
      jinit_JObject_0();
      jfields_AllBinaryRendererBase3();
      return this;
   }
   virtual void update(JObject gl)
   {
        while (this.list.size() > 0) {
            OpenGLESImage openGLESImage;
            openGLESImage = ((OpenGLESImage)(this.list.removeAt(0)));
            if (openGLESImage != null) {
                openGLESImage.set_(gl);
            }
        }
   }
   virtual void add(Image image)
   {
        this.list.add(image);
   }
};


void AllBinaryRendererBase3_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


