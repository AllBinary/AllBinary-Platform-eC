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
// package org.allbinary.graphics.opengles.renderer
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
import "InitEmulatorFactory"
import "PreLogUtil"
import "GL10"
import "EGLConfig"

public class EmulatorCustomRenderer : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   RendererStrings renderStrings;

   void jfields_EmulatorCustomRenderer()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.renderStrings = RendererStrings_getInstance();
   }

   EmulatorCustomRenderer jinit_EmulatorCustomRenderer_0()
   {
      jinit_JObject_0();
      jfields_EmulatorCustomRenderer();
      return this;
   }
   virtual void onSurfaceCreated(JObject gl, EGLConfig eglConfig)
   {
        InitEmulatorFactory initEmulatorFactory;
        this.logUtil.putF(this.commonStrings.START, this, this.renderStrings.ON_SURFACE_CREATED);
        initEmulatorFactory = InitEmulatorFactory_getInstance();
        if (!initEmulatorFactory.isInitEmulator()) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                JString WAIT_FOR_EMULATOR;
                WAIT_FOR_EMULATOR = JR_lit("Waiting on Emulator Initialization");
                while (!initEmulatorFactory.isInitEmulator()) {
                    PreLogUtil_put(WAIT_FOR_EMULATOR, this, this.renderStrings.ON_SURFACE_CREATED);
                    Thread_sleep_1(180);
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
   }
};


void EmulatorCustomRenderer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


