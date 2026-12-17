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
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "CanvasStrings"
import "StringUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "NullDisplayable"
import "Displayable"
import "NullWaitGameRunnable"
import "GameRunnable"
import "GameInputMappingCanvas"
import "GameInputMappingInstructionsCanvas"
import "HighScoresCanvas"
import "MyCanvas"
import "PreLogUtil"
import "StringMaker"
import "NullRunnable"
import "CommonSeps"
import "Features"
import "SWTUtil"
import "OpenGLFeatureFactory"
import "J2MEUtil"
import "DemoCanvas"
import "AllBinaryGameCanvas"
import "GraphicsStrings"

public class CurrentDisplayableFactory : JObject
{
public:
   CommonStrings commonStrings;
   CanvasStrings canvasStrings;
   StringUtil stringUtil;
   JString SET_DISPLAYABLE;
   JString SET_RUNNABLE;
   JString CLEAR_RUNNABLE;
   JString SET_USED_RUNNABLE;
   JString RUNNABLE;
   JString RUNNABLE_WAS_ALREADY_IN_USE;
   BasicArrayList DEFAULT_CHILD_NAME_LIST;
   Displayable displayable;
   Displayable openGlReadydisplayable;
   GameRunnable runnable;
   GameRunnable usedRunnable;

   void jfields_CurrentDisplayableFactory()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.canvasStrings = CanvasStrings_getInstance();
    this.stringUtil = StringUtil_getInstance();
    this.SET_DISPLAYABLE = JR_lit("setDisplayable");
    this.SET_RUNNABLE = JR_lit("setRunnable");
    this.CLEAR_RUNNABLE = JR_lit("clearRunnable");
    this.SET_USED_RUNNABLE = JR_lit("setUsedRunnable");
    this.RUNNABLE = JR_lit("Runnable: ");
    this.RUNNABLE_WAS_ALREADY_IN_USE = JR_lit("Runnable was already in use: ");
    this.DEFAULT_CHILD_NAME_LIST = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.displayable = NullDisplayable_getInstance();
    this.openGlReadydisplayable = NullDisplayable_getInstance();
    this.runnable = NullWaitGameRunnable_getInstance();
    this.usedRunnable = NullWaitGameRunnable_getInstance();
   }
   CurrentDisplayableFactory jinit_CurrentDisplayableFactory_0()
   {
      jinit_JObject_0();
      jfields_CurrentDisplayableFactory();
      {
        this.DEFAULT_CHILD_NAME_LIST.add(this.canvasStrings.ABOUT);
        this.DEFAULT_CHILD_NAME_LIST.add(this.canvasStrings.OPTIONS);
        this.DEFAULT_CHILD_NAME_LIST.add((GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_NAME));
        this.DEFAULT_CHILD_NAME_LIST.add((GameInputMappingInstructionsCanvas_jclinit(), GameInputMappingInstructionsCanvas_NAME));
        this.DEFAULT_CHILD_NAME_LIST.add((HighScoresCanvas_jclinit(), HighScoresCanvas_NAME));
      }
      return this;
   }
   virtual void setMyCanvas(MyCanvas displayable)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        if (JR_isA(this.displayable, class(MyCanvas))) {
            if (displayable.hasChild(((MyCanvas)(this.displayable)))) {
                jtemp3 = (StringMaker { }).jinit_StringMaker_0();
                jtemp2 = jtemp3.append(JR_lit("Child Displayable is already set for: "));
                jtemp1 = jtemp2.append(this.stringUtil.toString1(displayable));
                PreLogUtil_put(jtemp1.toString(), this, this.SET_DISPLAYABLE);
                return;
            }
        }
        this.setDisplayable(displayable);
   }
   virtual void setDisplayable(Displayable displayable)
   {
        this.displayable = displayable;
        this.setOpenGlReadydisplayable(displayable);
   }
   virtual void setOpenGlReadydisplayable(Displayable openGlReadydisplayable)
   {
        this.openGlReadydisplayable = openGlReadydisplayable;
        this.update();
   }
   virtual Displayable getOpenGlReadydisplayable()
   {
        return this.openGlReadydisplayable;
   }
   virtual void setRunnable(GameRunnable runnable)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(this.RUNNABLE);
        jtemp4 = jtemp5.append(this.stringUtil.toString1(runnable));
        PreLogUtil_put(jtemp4.toString(), this, this.SET_RUNNABLE);
        this.runnable = runnable;
        if (this.usedRunnable != this.runnable) {
            this.update();
        } else {
            jtemp9 = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = jtemp9.append(this.RUNNABLE_WAS_ALREADY_IN_USE);
            jtemp7 = jtemp8.append(this.stringUtil.toString1(runnable));
            PreLogUtil_put(jtemp7.toString(), this, this.SET_RUNNABLE);
        }
   }
   virtual void clearRunnable()
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
        jtemp12 = (StringMaker { }).jinit_StringMaker_0();
        jtemp11 = jtemp12.append(this.RUNNABLE);
        jtemp10 = jtemp11.append(this.stringUtil.toString1(NullRunnable_getInstance()));
        PreLogUtil_put(jtemp10.toString(), this, this.CLEAR_RUNNABLE);
        this.setUsedRunnable(NullWaitGameRunnable_getInstance());
   }
   void update()
   {
      OpenGLFeatureFactory jtemp13;
      OpenGLFeatureFactory jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      OpenGLFeatureFactory jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      GraphicsStrings jtemp28;
      StringMaker jtemp29;
      StringMaker jtemp30;
      StringMaker jtemp31;
      StringMaker jtemp32;
      StringMaker jtemp33;
        JR_monitorEnter((JObject)(void *)(this));
        {
            CommonSeps commonSeps;
            Features features;
            StringMaker stringMaker;
            commonSeps = CommonSeps_getInstance();
            features = Features_getInstance();
            stringMaker = (StringMaker { }).jinit_StringMaker_0();
            stringMaker.append(this.stringUtil.toString1(this.openGlReadydisplayable));
            jtemp13 = OpenGLFeatureFactory_getInstance();
            if ((SWTUtil_jclinit(), SWTUtil_isSWT) && !features.isDefault(jtemp13.OPENGL)) {
                jtemp33 = stringMaker.append(commonSeps.SPACE);
                jtemp32 = jtemp33.append((SWTUtil_jclinit(), SWTUtil_SWT));
                jtemp31 = jtemp32.append(commonSeps.SPACE);
                jtemp30 = jtemp31.append(this.RUNNABLE);
                jtemp29 = jtemp30.append(this.stringUtil.toString1(NullRunnable_getInstance()));
                PreLogUtil_put(jtemp29.toString(), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(NullWaitGameRunnable_getInstance());
            } else if (J2MEUtil_isHTML()) {
                jtemp28 = GraphicsStrings_getInstance();
                jtemp27 = stringMaker.append(commonSeps.SPACE);
                jtemp26 = jtemp27.append(jtemp28.HTML);
                jtemp25 = jtemp26.append(commonSeps.SPACE);
                jtemp24 = jtemp25.append(this.RUNNABLE);
                jtemp23 = jtemp24.append(this.stringUtil.toString1(this.runnable));
                PreLogUtil_put(jtemp23.toString(), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(this.runnable);
            } else if (JR_isA(this.openGlReadydisplayable, class(DemoCanvas)) || JR_isA(this.openGlReadydisplayable, class(AllBinaryGameCanvas)) || features.isDefault(jtemp14.OPENGL)) {
                jtemp22 = OpenGLFeatureFactory_getInstance();
                jtemp21 = stringMaker.append(commonSeps.SPACE);
                jtemp20 = jtemp21.append(jtemp22.OPENGL.toString());
                jtemp19 = jtemp20.append(commonSeps.SPACE);
                jtemp18 = jtemp19.append(this.RUNNABLE);
                jtemp17 = jtemp18.append(this.stringUtil.toString1(this.runnable));
                PreLogUtil_put(jtemp17.toString(), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(this.runnable);
            } else {
                jtemp16 = stringMaker.append(this.RUNNABLE);
                jtemp15 = jtemp16.append(this.stringUtil.toString1(NullRunnable_getInstance()));
                PreLogUtil_put(jtemp15.toString(), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(NullWaitGameRunnable_getInstance());
            }
        }
        JR_monitorExit((JObject)(void *)(this));
   }
   virtual Displayable getDisplayable()
   {
        return this.displayable;
   }
   virtual GameRunnable getUsedRunnable()
   {
        return this.usedRunnable;
   }
   virtual void setUsedRunnable(GameRunnable usedRunnable)
   {
      StringMaker jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      CommonSeps jtemp39;
        jtemp38 = (StringMaker { }).jinit_StringMaker_0();
        jtemp39 = CommonSeps_getInstance();
        jtemp37 = jtemp38.append(this.RUNNABLE);
        jtemp36 = jtemp37.append(this.stringUtil.toString1(this.runnable));
        jtemp35 = jtemp36.append(jtemp39.COLON_SEP);
        jtemp34 = jtemp35.append(this.stringUtil.toString1(usedRunnable));
        PreLogUtil_put(jtemp34.toString(), this, this.SET_USED_RUNNABLE);
        this.usedRunnable = usedRunnable;
   }
};

CurrentDisplayableFactory CurrentDisplayableFactory_instance;

void CurrentDisplayableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CurrentDisplayableFactory_instance = (CurrentDisplayableFactory { }).jinit_CurrentDisplayableFactory_0();
}

CurrentDisplayableFactory CurrentDisplayableFactory_getInstance()
{
        return (CurrentDisplayableFactory_jclinit(), CurrentDisplayableFactory_instance);
}


