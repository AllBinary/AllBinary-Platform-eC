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
import "BaseMenuBehavior"
import "AllBinaryGameCanvas"
import "DisplayChangeEvent"
import "GameCanvasNonBotPaintable"

public class InGameMenuBehavior : BaseMenuBehavior
{
public:

   InGameMenuBehavior jinit_InGameMenuBehavior_0()
   {
      jinit_BaseMenuBehavior_0();
      return this;
   }
   virtual void onDisplayChangeEvent(AllBinaryGameCanvas allBinaryGameCanvas, DisplayChangeEvent displayChangeEvent)
   {
        allBinaryGameCanvas.updateMenuFromEvent(displayChangeEvent);
   }
   virtual void initSpecialPaint(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.setNonBotPaintableP((GameCanvasNonBotPaintable { }).jinit_GameCanvasNonBotPaintable_1(allBinaryGameCanvas));
   }
   virtual void initMenu(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.initMenu2();
   }
   virtual void updateMenu(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.initMenu2();
   }
   virtual void popupMenu(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.popupMenu2();
   }
   virtual void closeMenu(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.closeMenu2();
   }
};

InGameMenuBehavior InGameMenuBehavior_instanceC;

void InGameMenuBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InGameMenuBehavior_instanceC = (InGameMenuBehavior { }).jinit_InGameMenuBehavior_0();
}

InGameMenuBehavior InGameMenuBehavior_getInstance()
{
        return (InGameMenuBehavior_jclinit(), InGameMenuBehavior_instanceC);
}


