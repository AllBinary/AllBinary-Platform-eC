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
// package org.allbinary.game.paint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Paintable"
import "Graphics"

public class MainGameDemoStatePaintable : Paintable
{
public:
   Paintable ownershipPaintableInterface;
   Paintable menuPaintableInterface;
   MainGameDemoStatePaintable jinit_MainGameDemoStatePaintable_2(Paintable ownershipPaintableInterface, Paintable menuPaintableInterface)
   {
      jinit_Paintable_0();
      {
        this.ownershipPaintableInterface = ownershipPaintableInterface;
        this.menuPaintableInterface = menuPaintableInterface;
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        this.menuPaintableInterface.paint(graphics);
        this.ownershipPaintableInterface.paint(graphics);
   }
   virtual Paintable getOwnershipPaintableInterface()
   {
        return this.ownershipPaintableInterface;
   }
   virtual Paintable getMenuPaintableInterface()
   {
        return this.menuPaintableInterface;
   }
};


void MainGameDemoStatePaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


