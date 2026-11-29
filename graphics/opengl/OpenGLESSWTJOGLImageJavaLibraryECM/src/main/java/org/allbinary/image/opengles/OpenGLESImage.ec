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
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "CommonStrings"
import "PlatformBitmapBase"
import "OpenGLESImageProcessor"
import "OpenGLESImageTranslate"
import "OpenGLESImageProperties"
import "PostLoadImageProcessor"
import "OpenGLImageCacheFactory"
import "OpenGLESPostLoadPlatformImage"
import "GL"
import "GL10"
import "GraphicsStrings"
import "StringMaker"

//OpenGLESSWTJOGLImageJavaLibrary
public class OpenGLESImage : Image
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   PlatformTextureBaseFactory textureFactory;
   PlatformBitmapBase openGLBitmap;
   OpenGLESImageProcessor imageProcessor;
   OpenGLESImageTranslate openGLESImageTranslate;
   OpenGLESImageProperties openGLESImageProperties;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OpenGLSurfaceChangedInterface") || Image::jimplements(jname);
   }

   void jfields_OpenGLESImage()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageProcessor = OpenGLESImageProcessor_getInstance();
    this.openGLESImageTranslate = OpenGLESImageTranslate_getInstance();
    this.openGLESImageProperties = (OpenGLESImageProperties { }).jinit_OpenGLESImageProperties_0();
   }
   OpenGLESImage jinit_OpenGLESImage_3(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
   {
      ImageCache jtemp1;
      {
        jinit_Image_2(image.getName(), (PostLoadImageProcessor_jclinit(), PostLoadImageProcessor_NULL_POST_LOAD_IMAGE_PROCESSOR));
        jfields_OpenGLESImage();
        this.openGLBitmap = bitmapFactory.createBitmap(image);
        this.textureFactory = textureFactory;
        jtemp1 = OpenGLImageCacheFactory_getInstance();
        jtemp1.init(this);
        this.platformImage = OpenGLESPostLoadPlatformImage_getInstance();
      }
      return this;
   }
   virtual int getHeight()
   {
        return ((int) (this.openGLBitmap.getHeight() * this.openGLESImageProperties.scaleY2));
   }
   virtual int getWidth()
   {
        return ((int) (this.openGLBitmap.getWidth() * this.openGLESImageProperties.scaleX2));
   }
   virtual void set_(JObject gl)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual bool initTexture(JObject gl)
   {
        if (!(OpenGLESImage_jclinit(), OpenGLESImage_texture2dList).contains(this)) {
            int * textures;
            (OpenGLESImage_jclinit(), OpenGLESImage_texture2dList).add(this);
            textures = ((int *) JR_newArray(sizeof(int), 1));
            ((void (*)(void *, int))JR_method(gl, "glEnable"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
            if (this.openGLESImageProperties.textureID != -1) {
                textures[0] = this.openGLESImageProperties.textureID;
                ((void (*)(void *, int, void *, int))JR_method(gl, "glDeleteTextures_3"))(gl, 1, textures, 0);
            }
            ((void (*)(void *, int, void *, int))JR_method(gl, "glGenTextures_3"))(gl, 1, textures, 0);
            this.openGLESImageProperties.textureID = textures[0];
            ((void (*)(void *, int, int))JR_method(gl, "glBindTexture"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D), this.openGLESImageProperties.textureID);
            ((void (*)(void *, int, int, float))JR_method(gl, "glTexParameterf"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D), (GL10_jclinit(), GL10_GL_TEXTURE_MIN_FILTER), (GL10_jclinit(), GL10_GL_NEAREST));
            ((void (*)(void *, int, int, float))JR_method(gl, "glTexParameterf"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D), (GL10_jclinit(), GL10_GL_TEXTURE_WRAP_S), (GL10_jclinit(), GL10_GL_CLAMP_TO_EDGE));
            ((void (*)(void *, int, int, float))JR_method(gl, "glTexParameterf"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D), (GL10_jclinit(), GL10_GL_TEXTURE_WRAP_T), (GL10_jclinit(), GL10_GL_CLAMP_TO_EDGE));
            return true;
        }
        return false;
   }
   virtual void drawRegion(JObject gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
   {
   }
   virtual void draw(JObject gl, int x, int y, int z)
   {
   }
   virtual int getType()
   {
        return OpenGLESImage_TYPE;
   }
   virtual JString toString()
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        GraphicsStrings graphicsStrings;
        graphicsStrings = GraphicsStrings_getInstance();
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(this.getName());
        jtemp4 = jtemp5.append(Image::toString());
        jtemp3 = jtemp4.append(graphicsStrings.OPACITY);
        jtemp2 = jtemp3.appendfloat(this.openGLESImageProperties.alphaf);
        return jtemp2.toString();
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


