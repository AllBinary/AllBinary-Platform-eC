// Generated Code Do Not Modify
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Image"
import "OpenGLUtil"
import "OpenGLESImageExclusionUtil"
import "OpenGLESImage"

// Shares image operations between the SWT and OpenGL implementations. 
public class SwtOpenGLESImageBridge : JObject
{
public:
   SwtOpenGLESImageBridge jinit_SwtOpenGLESImageBridge_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void SwtOpenGLESImageBridge_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Image SwtOpenGLESImageBridge_addImage(OpenGLUtil util, Image image)
{
        return util.addImage(image);
}

bool SwtOpenGLESImageBridge_isCustomScaling(OpenGLESImageExclusionUtil util, Image image)
{
        return util.isCustomScaling(image);
}

OpenGLESImage SwtOpenGLESImageBridge_getOpenGLESImage(Image image)
{
        return ((OpenGLESImage)(image));
}

Image SwtOpenGLESImageBridge_getBitmapImage(OpenGLESImage image)
{
        return image.openGLBitmap.getImage();
}

Image SwtOpenGLESImageBridge_asImage(OpenGLESImage image)
{
        return image;
}


