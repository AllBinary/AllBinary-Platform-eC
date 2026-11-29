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
// package org.allbinary.input.motion.gesture.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "BasicColorFactory"
import "BasicColor"
import "BasicArrayListD"
import "BasicArrayList"
import "MotionGestureToMotionGestureActionAssociation"
import "CompleteMotionGestureInputEvent"

public class MotionGestureConfiguration : JObject
{
public:
   bool diagonalMotionGestureAllowed;
   int diagonalTolerance;
   int minimumMotionGesture;
   JString button;
   BasicColor color;
   bool executingActions;
   int mouseButtonMask;
   BasicArrayList activeCommands;

   void jfields_MotionGestureConfiguration()
   {
      StringUtil jtemp1;
      BasicColorFactory jtemp2;
    this.diagonalMotionGestureAllowed = true;
    this.diagonalTolerance = 7;
    this.minimumMotionGesture = 9;
    jtemp1 = StringUtil_getInstance();
    this.button = jtemp1.EMPTY_STRING;
    jtemp2 = BasicColorFactory_getInstance();
    this.color = jtemp2.BLUE;
    this.executingActions = true;
    this.mouseButtonMask = 0;
    this.activeCommands = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   MotionGestureConfiguration jinit_MotionGestureConfiguration_0()
   {
      jinit_JObject_0();
      jfields_MotionGestureConfiguration();
      {
      }
      return this;
   }
   virtual void addMotionGestureAction(BasicArrayList list, CompleteMotionGestureInputEvent commandAction)
   {
        this.activeCommands.add((MotionGestureToMotionGestureActionAssociation { }).jinit_MotionGestureToMotionGestureActionAssociation_2(list, commandAction));
   }
   virtual void clearMotionGestureAction()
   {
        this.activeCommands.clear();
   }
   virtual BasicArrayList getAssociateCommandActionsList()
   {
        return this.activeCommands;
   }
   virtual bool isDiagonalMotionGestureAllowed()
   {
        return this.diagonalMotionGestureAllowed;
   }
   virtual bool isExecutingActionsAllowed()
   {
        return this.executingActions;
   }
   virtual void setExecutingActionsAllowed(bool executingActionAllowed)
   {
        this.executingActions = executingActionAllowed;
   }
   virtual void setDiagonalMotionGestureAllowed(bool diagonalMotionGestureAllowed)
   {
        this.diagonalMotionGestureAllowed = diagonalMotionGestureAllowed;
   }
   virtual int getDiagonalTolerance()
   {
        return this.diagonalTolerance;
   }
   virtual void setDiagonalTolerance(int diagonalTolerance)
   {
        this.diagonalTolerance = diagonalTolerance;
   }
   virtual int getMinimumMotionGesture()
   {
        return this.minimumMotionGesture;
   }
   virtual void setMinimumMotionGesture(int minimumMotionGesture)
   {
        this.minimumMotionGesture = minimumMotionGesture;
   }
   virtual JString getButton()
   {
        return this.button;
   }
   virtual void setButton(JString button)
   {
        this.button = button;
   }
   virtual BasicColor getColor()
   {
        return this.color;
   }
   virtual void setColor(BasicColor color)
   {
        this.color = color;
   }
   virtual int getMouseButtonMask()
   {
        return this.mouseButtonMask;
   }
   virtual void setMouseButtonMask(int mouseButtonMask)
   {
        this.mouseButtonMask = mouseButtonMask;
   }
};


void MotionGestureConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


