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
// package org.allbinary.input.motion.gesture.observer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CompleteMotionGestureListenerInterface"
import "LogUtil"
import "CommonStrings"
import "CompleteMotionGestureInputEventHandler"
import "GameKeyFromMotionGestureEventListener"
import "MotionGestureConfigurationFactory"
import "MotionGestureConfiguration"
import "BasicArrayList"
import "MotionGestureToMotionGestureActionAssociation"
import "GameKeyCompleteMotionGestureInputEvent"

public class ResolveCompleteMotionGestureListener : JObject
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CompleteMotionGestureListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_ResolveCompleteMotionGestureListener()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ResolveCompleteMotionGestureListener jinit_ResolveCompleteMotionGestureListener_0()
   {
      CompleteMotionGestureInputEventHandler jtemp1;
      jinit_JObject_0();
      jfields_ResolveCompleteMotionGestureListener();
      {
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(JR_lit("MotionGesture to CompleteMotionGesture Reciever"), this, commonStrings.CONSTRUCTOR);
        jtemp1 = CompleteMotionGestureInputEventHandler_getInstance();
        jtemp1.addListener((GameKeyFromMotionGestureEventListener { }).jinit_GameKeyFromMotionGestureEventListener_0());
      }
      return this;
   }
   virtual void onMotionGestureCompleted(BasicArrayList list)
   {
      CompleteMotionGestureInputEventHandler jtemp2;
        MotionGestureConfiguration configuration;
        BasicArrayList commandActionsList;
        int size;
        configuration = MotionGestureConfigurationFactory_getInstance();
        commandActionsList = configuration.getAssociateCommandActionsList();
        size = commandActionsList.size();
        { int index; for (index = size - 1; index >= 0; index--) {
            MotionGestureToMotionGestureActionAssociation association;
            association = ((MotionGestureToMotionGestureActionAssociation)(commandActionsList.objectArray[JR_index((void *)(commandActionsList.objectArray), index)]));
            if (association.isMotionGestureArrayEquals(list) == true) {
                GameKeyCompleteMotionGestureInputEvent completeMotionGestureInputEvent;
                completeMotionGestureInputEvent = ((GameKeyCompleteMotionGestureInputEvent)(association.getCommandAction()));
                jtemp2 = CompleteMotionGestureInputEventHandler_getInstance();
                jtemp2.fireEvent(completeMotionGestureInputEvent);
                break;
            }
        } }
   }
};


void ResolveCompleteMotionGestureListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


