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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "TouchButtonInput"

public class CurrentlyPressedTouchButtonSingleton : JObject
{
public:
   BasicArrayList list;

   void jfields_CurrentlyPressedTouchButtonSingleton()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   CurrentlyPressedTouchButtonSingleton jinit_CurrentlyPressedTouchButtonSingleton_0()
   {
      jinit_JObject_0();
      jfields_CurrentlyPressedTouchButtonSingleton();
      {
      }
      return this;
   }
   virtual int size()
   {
        return this.list.size();
   }
   virtual TouchButtonInput removeAt(int index)
   {
        return ((TouchButtonInput)(this.list.removeAt(index)));
   }
   virtual bool remove(TouchButtonInput touchButtonInput)
   {
        return this.list.remove(touchButtonInput);
   }
   virtual TouchButtonInput get_(int index)
   {
        return ((TouchButtonInput)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
   }
   virtual bool contains(TouchButtonInput touchButtonInput)
   {
        return this.list.contains(touchButtonInput);
   }
   virtual void add(TouchButtonInput touchButtonInput)
   {
        this.list.add(touchButtonInput);
   }
};

CurrentlyPressedTouchButtonSingleton CurrentlyPressedTouchButtonSingleton_instance;

void CurrentlyPressedTouchButtonSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CurrentlyPressedTouchButtonSingleton_instance = (CurrentlyPressedTouchButtonSingleton { }).jinit_CurrentlyPressedTouchButtonSingleton_0();
}

CurrentlyPressedTouchButtonSingleton CurrentlyPressedTouchButtonSingleton_getInstance()
{
        return (CurrentlyPressedTouchButtonSingleton_jclinit(), CurrentlyPressedTouchButtonSingleton_instance);
}


