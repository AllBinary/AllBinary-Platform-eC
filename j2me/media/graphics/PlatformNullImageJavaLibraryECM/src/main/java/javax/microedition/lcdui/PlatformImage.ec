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
// package javax.microedition.lcdui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullImage"
import "Image"
import "Graphics"
import "NullUtil"

//PlatformNullImageJavaLibrary
public class PlatformImage : JObject
{
public:

   PlatformImage jinit_PlatformImage_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getImage_1_Object(JObject graphicsSurface2)
   {
        return (NullImage_jclinit(), NullImage_NULL_IMAGE);
   }
   virtual int getSurfaceWidth_2_Objectint(JObject graphicsSurface2, int width)
   {
        return width;
   }
   virtual int getSurfaceHeight_2_Objectint(JObject graphicsSurface2, int height)
   {
        return height;
   }
   virtual int getWidth_2_Imageint(Image image, int width)
   {
        return width;
   }
   virtual int getHeight_2_Imageint(Image image, int height)
   {
        return height;
   }
   virtual Graphics getGraphics_4_ObjectintintImage(JObject graphicsSurface, int width, int height, Image image)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void drawImage_6_ImageintintintGraphicsObject(Image image, int x, int y, int anchor, Graphics g2, JObject g)
   {
   }
   virtual void drawRegion_10_ImageintintintintintintintintGraphics(Image image, int x_src, int y_src, int width, int height, int transform, int x_dst, int y_dst, int anchor, Graphics g)
   {
   }
   virtual void getRGB_8_intAintintintintintintImage(int * argb, int offset, int scanlength, int x, int y, int width, int height, Image image)
   {
   }
   virtual void setRGB_8_intAintintintintintintImage(int * argb, int offset, int scanlength, int x, int y, int width, int height, Image image)
   {
   }
   virtual int * getData_1_Image(Image image)
   {
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        return jtemp1.NULL_INT_ARRAY;
   }
};


void PlatformImage_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


