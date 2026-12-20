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
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Image"
import "OpenGLSurfaceChangedInterface"
import "NullImage"
import "PlatformBitmapBaseFactory"
import "PlatformTextureBaseFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "CommonStrings"
import "PlatformBitmapBase"
import "OpenGLESImageProperties"
import "OpenGLESImageProcessor"
import "OpenGLESImageTranslate"
import "GL"
import "GL10"

//OpenGLESNullImageJavaLibrary
public class OpenGLESImage : Image
{
public:
   CommonStrings commonStrings;
   PlatformTextureBaseFactory textureFactory;
   PlatformBitmapBase openGLBitmap;
   OpenGLESImageProperties openGLESImageProperties;
   OpenGLESImageProcessor imageProcessor;
   OpenGLESImageTranslate openGLESImageTranslate;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OpenGLSurfaceChangedInterface") || Image::jimplements(jname);
   }

   void jfields_OpenGLESImage()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.openGLESImageProperties = (OpenGLESImageProperties { }).jinit_OpenGLESImageProperties_0();
    this.imageProcessor = OpenGLESImageProcessor_getInstance();
    this.openGLESImageTranslate = OpenGLESImageTranslate_getInstance();
   }
   OpenGLESImage jinit_OpenGLESImage_3(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
   {
      jinit_Image_0();
      jfields_OpenGLESImage();
      {
        this.openGLBitmap = bitmapFactory.createBitmap(image);
        this.textureFactory = textureFactory;
      }
      return this;
   }
   virtual void set_(JObject gl)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual bool initTexture(JObject gl)
   {
        return false;
   }
   virtual void drawRegion(JObject gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
   {
   }
   virtual void draw(JObject gl, int x, int y, int z)
   {
   }
   virtual int getType_0()
   {
        return OpenGLESImage_TYPE;
   }
};

OpenGLESImage OpenGLESImage_NULL_OPENGL_IMAGE;
BasicArrayList OpenGLESImage_texture2dList;
int OpenGLESImage_TYPE = 4;

void OpenGLESImage_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLESImage_NULL_OPENGL_IMAGE = (OpenGLESImage { }).jinit_OpenGLESImage_3((NullImage_jclinit(), NullImage_NULL_IMAGE), (PlatformBitmapBaseFactory_jclinit(), PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORY), (PlatformTextureBaseFactory_jclinit(), PlatformTextureBaseFactory_NULL_PLATFORM_TEXTURE_BASE_FACTORY));
   
   OpenGLESImage_texture2dList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
}


