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
// package org.allbinary.input.motion.gesture
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "CompleteMotionGestureInputEvent"

public class MotionGestureToMotionGestureActionAssociation : JObject
{
public:
   BasicArrayList list;
   CompleteMotionGestureInputEvent motionGestureAction;
   MotionGestureToMotionGestureActionAssociation jinit_MotionGestureToMotionGestureActionAssociation_2(BasicArrayList list, CompleteMotionGestureInputEvent commandAction)
   {
      jinit_JObject_0();
      {
        this.list = list;
        this.motionGestureAction = commandAction;
      }
      return this;
   }
   virtual BasicArrayList getMotionGesture()
   {
        return this.list;
   }
   virtual void setMotionGestures(BasicArrayList list)
   {
        this.list = list;
   }
   virtual CompleteMotionGestureInputEvent getCommandAction()
   {
        return this.motionGestureAction;
   }
   virtual void setMotionGestureAction(CompleteMotionGestureInputEvent commandAction)
   {
        this.motionGestureAction = commandAction;
   }
   virtual bool isMotionGestureArrayEquals(BasicArrayList aList)
   {
        int size;
        size = aList.size();
        if (this.list.size() != size) {
            return false;
        }
        { int i; for (i = size - 1; i >= 0; i--) {
            if (aList.objectArray[JR_index((void *)(aList.objectArray), i)] != this.list.objectArray[JR_index((void *)(this.list.objectArray), i)]) {
                return false;
            }
        } }
        return true;
   }
};


void MotionGestureToMotionGestureActionAssociation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


