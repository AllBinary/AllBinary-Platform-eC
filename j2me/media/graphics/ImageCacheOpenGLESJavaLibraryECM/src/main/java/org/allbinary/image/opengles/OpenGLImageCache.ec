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
import "ImageCache"
import "ImageCacheFactory"
import "PreResourceImageUtil"
import "NullGL10"
import "GL10"
import "SynchObject"
import "BasicArrayListD"
import "BasicArrayList"
import "AllBinaryRendererBase3"
import "OpenGLESImage"
import "Image"
import "NullImage"
import "InputStream"

//ImageCacheOpenGLESJavaLibrary
public class OpenGLImageCache : ImageCache
{
public:
   ImageCache imageCache;
   PreResourceImageUtil preResourceImageUtil;
   JObject gl;
   SynchObject lock;
   BasicArrayList list;
   AllBinaryRendererBase3 renderer;

   void jfields_OpenGLImageCache()
   {
    this.imageCache = ImageCacheFactory_getInstance();
    this.preResourceImageUtil = PreResourceImageUtil_getInstance();
    this.gl = (NullGL10_jclinit(), NullGL10_NULL_GL10);
    this.lock = (SynchObject { }).jinit_SynchObject_0();
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.renderer = (AllBinaryRendererBase3 { }).jinit_AllBinaryRendererBase3_0();
   }
   OpenGLImageCache jinit_OpenGLImageCache_0()
   {
      jinit_ImageCache_0();
      jfields_OpenGLImageCache();
      {
      }
      return this;
   }
   virtual void addListener(JObject renderer)
   {
        this.renderer = ((AllBinaryRendererBase3)(renderer));
   }
   virtual void update(JObject gl)
   {
        this.gl = gl;
        JR_monitorEnter((JObject)(void *)(this.lock));
        {
            { int index; for (index = this.list.size() - 1; index >= 0; index--) {
                OpenGLESImage openGLESImage;
                openGLESImage = (((OpenGLESImage)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)])));
                if (openGLESImage != (OpenGLESImage_jclinit(), OpenGLESImage_NULL_OPENGL_IMAGE)) {
                    openGLESImage.set_(gl);
                }
            } }
        }
        JR_monitorExit((JObject)(void *)(this.lock));
   }
   virtual Image createImage(JString caller, int width, int height)
   {
        int textureSize;
        Image image2;
        Image image;
        textureSize = width;
        if (height > width) {
            textureSize = height;
        }
        while ((textureSize % 4) != 0) {
            textureSize++;
        }
        width = textureSize;
        height = textureSize;
        image2 = this.imageCache.get_(caller, width, height);
        image = this.preResourceImageUtil.encapsulate(image2);
        JR_monitorEnter((JObject)(void *)(this.lock));
        {
            if (image != (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
                this.list.add(image);
            }
        }
        JR_monitorExit((JObject)(void *)(this.lock));
        return image;
   }
   virtual Image createImageFromInputStream(JObject key, InputStream inputStream)
   {
        Image cachedImage;
        Image image;
        cachedImage = this.imageCache.getWithKey(key);
        image = this.preResourceImageUtil.encapsulate(cachedImage);
        JR_monitorEnter((JObject)(void *)(this.lock));
        {
            if (image != (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
                this.list.add(image);
            }
        }
        JR_monitorExit((JObject)(void *)(this.lock));
        return image;
   }
   virtual JObject getGlP()
   {
        return this.gl;
   }
   virtual void init(Image image)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JR_monitorEnter((JObject)(void *)(this.lock));
            {
                if (this.list.contains(image)) {
                    JR_throw((RuntimeException { }).jinit_RuntimeException_0());
                }
                this.list.add(image);
            }
            JR_monitorExit((JObject)(void *)(this.lock));
            this.renderer.add(image);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void OpenGLImageCache_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


