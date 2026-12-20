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
import "OpenGLESImage"
import "LogUtil"
import "DisplayInfoSingleton"
import "Image"
import "PlatformBitmapBaseFactory"
import "PlatformTextureBaseFactory"
import "DisplayChangeEvent"
import "GL11"
import "GL10"
import "GL11Ext"
import "OpenGLLogUtil"
import "GL"

//Many devices don't support this even though it is supposed to
public class OpenGLESGL11ExtImage : OpenGLESImage
{
public:
   LogUtil logUtil;
   int a;
   int * rectangle;

   void jfields_OpenGLESGL11ExtImage()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OpenGLESGL11ExtImage jinit_OpenGLESGL11ExtImage_3(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
   {
      DisplayInfoSingleton jtemp1;
      {
        jinit_OpenGLESImage_3(image, bitmapFactory, textureFactory);
        jfields_OpenGLESGL11ExtImage();
        jtemp1 = DisplayInfoSingleton_getInstance();
        this.onDisplayChangeEvent(jtemp1.displayChangeEvent);
        this.rectangle = ((int *) JR_arrayOfInt(sizeof(int), 4, 0, this.getHeight_0(), this.getWidth_0(), -this.getHeight_0()));
      }
      return this;
   }
   virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
   {
      DisplayInfoSingleton jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("onResize"));
            jtemp2 = DisplayInfoSingleton_getInstance();
            this.a = jtemp2.getLastHeight() - this.getHeight_0();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onResize"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void set_(JObject gl)
   {
      DisplayInfoSingleton jtemp3;
      OpenGLLogUtil jtemp4;
        JObject gl11;
        jtemp3 = DisplayInfoSingleton_getInstance();
        this.onDisplayChangeEvent(jtemp3.displayChangeEvent);
        gl11 = ((JObject)(gl));
        if (OpenGLESImage::initTexture(gl11)) {
            this.textureFactory.load(gl11, (GL10_jclinit(), GL10_GL_TEXTURE_2D), 0, this, 0, true);
            ((void (*)(void *, int, int, void *, int))JR_method(gl11, "glTexParameteriv_4"))(gl11, (GL10_jclinit(), GL10_GL_TEXTURE_2D), (GL11Ext_jclinit(), GL11Ext_GL_TEXTURE_CROP_RECT_OES), (void *)(this.rectangle), 0);
            ((void (*)(void *, int))JR_method(gl11, "glDisable"))(gl11, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
            jtemp4 = OpenGLLogUtil_getInstance();
            jtemp4.logError_2(gl11, this);
        }
   }
   virtual void draw(JObject gl, int x, int y, int z)
   {
        JObject gl11Ext;
        ((void (*)(void *, int))JR_method(gl, "glEnable"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
        ((void (*)(void *, int, int))JR_method(gl, "glBindTexture"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D), this.openGLESImageProperties.textureID);
        gl11Ext = ((JObject)(gl));
        ((void (*)(void *, float, float, float, float, float))JR_method(gl11Ext, "glDrawTexfOES"))(gl11Ext, ((float) x), ((float) (this.a - y)), ((float) z), ((float) this.getWidth_0()), ((float) this.getHeight_0()));
        ((void (*)(void *, int))JR_method(gl, "glDisable"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
   }
};


void OpenGLESGL11ExtImage_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


