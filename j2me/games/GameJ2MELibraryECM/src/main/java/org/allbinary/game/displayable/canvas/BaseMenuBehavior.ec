/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryGameCanvas"
import "DisplayChangeEvent"
import "NullPaintable"

public class BaseMenuBehavior : JObject
{
public:

   BaseMenuBehavior jinit_BaseMenuBehavior_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onDisplayChangeEvent(AllBinaryGameCanvas allBinaryGameCanvas, DisplayChangeEvent displayChangeEvent)
   {
   }
   virtual void initSpecialPaint(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.setNonBotPaintableP(NullPaintable_getInstance());
   }
   virtual void initMenu(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void updateMenu(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void popupMenu(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void closeMenu(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
};

BaseMenuBehavior BaseMenuBehavior_instance;

void BaseMenuBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BaseMenuBehavior_instance = (BaseMenuBehavior { }).jinit_BaseMenuBehavior_0();
}

BaseMenuBehavior BaseMenuBehavior_getInstance()
{
        return (BaseMenuBehavior_jclinit(), BaseMenuBehavior_instance);
}


