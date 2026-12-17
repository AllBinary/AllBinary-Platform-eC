// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "RendererStrings"
import "CanvasStrings"
import "DisplayInfoSingleton"
import "PreResourceImageUtil"
import "SynchObject"
import "BasicArrayListD"
import "BasicArrayList"
import "PreLogUtil"
import "CommonLabels"
import "OpenGLCapabilities"
import "GL10"
import "OpenGLLogUtil"
import "LoadTextures"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "OpenGLImageCacheFactory"
import "OpenGLImageCache"
import "OpenGLESGraphics"
import "Image"
import "OpenGLESImage"

public class OpenGLUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   RendererStrings renderStrings;
   CanvasStrings canvasStrings;
   DisplayInfoSingleton displayInfoSingleton;
   PreResourceImageUtil preResourceImageUtil;
   SynchObject lockObject;
   SynchObject anyType;
   BasicArrayList list;
   BasicArrayList runnableList;
   bool created;
   bool surfaceCreatedAndInitialized;

   void jfields_OpenGLUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.renderStrings = RendererStrings_getInstance();
    this.canvasStrings = CanvasStrings_getInstance();
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    this.preResourceImageUtil = PreResourceImageUtil_getInstance();
    this.lockObject = (SynchObject { }).jinit_SynchObject_0();
    this.anyType = (SynchObject { }).jinit_SynchObject_0();
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.runnableList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.created = false;
    this.surfaceCreatedAndInitialized = false;
   }

   OpenGLUtil jinit_OpenGLUtil_0()
   {
      jinit_JObject_0();
      jfields_OpenGLUtil();
      return this;
   }
   virtual void onSurfaceCreated_1(JObject gl)
   {
      CommonLabels jtemp1;
      OpenGLCapabilities jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (!this.created) {
                this.created = 1;
                jtemp1 = CommonLabels_getInstance();
                jtemp2 = OpenGLCapabilities_getInstance();
                PreLogUtil_put(JR_concat(JR_ofString(jtemp1.START_LABEL), JR_ofString(jtemp2.toString())), this, this.renderStrings.ON_SURFACE_CREATED);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void onSurfaceCreated_2(JObject gl, LoadTextures loadTextures)
   {
      OpenGLLogUtil jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            loadTextures.load(gl);
            jtemp3 = OpenGLLogUtil_getInstance();
            jtemp3.logError_1(gl);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void onSurfaceChanged(JObject gl, OpenGLESGraphics graphics)
   {
      OpenGLImageCache jtemp4;
        ProgressCanvas progressCanvas;
        if (!this.surfaceCreatedAndInitialized) {
            graphics.init();
            this.surfaceCreatedAndInitialized = 1;
        }
        graphics.update();
        progressCanvas = ProgressCanvasFactory_getInstance();
        progressCanvas.update(graphics);
        jtemp4 = (((OpenGLImageCache)(OpenGLImageCacheFactory_getInstance())));
        jtemp4.update(gl);
        this.processRunnables();
        this.set_(gl);
   }
   virtual Image addImage(Image image)
   {
        Image encapsulateImage;
        encapsulateImage = this.preResourceImageUtil.encapsulate(image);
        if (encapsulateImage != image) {
            JR_monitorEnter((JObject)(void *)(this.anyType));
            {
                this.list.add(encapsulateImage);
            }
            JR_monitorExit((JObject)(void *)(this.anyType));
            return encapsulateImage;
        }
        return image;
   }
   virtual void clear()
   {
        JR_monitorEnter((JObject)(void *)(this.anyType));
        {
            this.list.clear();
        }
        JR_monitorExit((JObject)(void *)(this.anyType));
   }
   virtual void addRunnable(JObject runnable)
   {
        JR_monitorEnter((JObject)(void *)(this.lockObject));
        {
            if (!this.runnableList.contains(runnable)) {
                this.runnableList.add(runnable);
                this.displayInfoSingleton.add(this.canvasStrings.SCALED_IMAGES);
            }
        }
        JR_monitorExit((JObject)(void *)(this.lockObject));
   }
   void processRunnables()
   {
        JR_monitorEnter((JObject)(void *)(this.lockObject));
        {
            JObject runnable;
            int size;
            runnable = null;
            size = this.runnableList.size();
            { int index; for (index = 0; index < size; index++) {
                runnable = ((JObject)(this.runnableList.get_(index)));
                ((void (*)(void *))JR_method(runnable, "run"))(runnable);
            } }
            this.runnableList.clear();
        }
        JR_monitorExit((JObject)(void *)(this.lockObject));
   }
   void set_(JObject gl)
   {
        int size;
        OpenGLESImage image;
        size = this.list.size();
        image = null;
        { int index2; for (index2 = 0; index2 < size; index2++) {
            image = ((OpenGLESImage)(this.list.get_(index2)));
            image.set_(gl);
        } }
   }
};

OpenGLUtil OpenGLUtil_instance;

void OpenGLUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLUtil_instance = (OpenGLUtil { }).jinit_OpenGLUtil_0();
}

OpenGLUtil OpenGLUtil_getInstance()
{
        return (OpenGLUtil_jclinit(), OpenGLUtil_instance);
}


