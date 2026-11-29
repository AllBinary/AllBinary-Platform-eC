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
import "StatePaintable"
import "Paintable"
import "NullPaintable"
import "Graphics"

public class BasicGameDemoPaintable : StatePaintable
{
public:
   Paintable mainDemoStatePaintable;
   Paintable ownershipPaintable;
   Paintable helpPaintableInterface;
   Paintable currentStatePaintable;

   void jfields_BasicGameDemoPaintable()
   {
    this.currentStatePaintable = NullPaintable_getInstance();
   }
   BasicGameDemoPaintable jinit_BasicGameDemoPaintable_3(Paintable mainDemoStatePaintable, Paintable ownershipPaintable, Paintable helpPaintableInterface)
   {
      jinit_StatePaintable_0();
      jfields_BasicGameDemoPaintable();
      {
        this.mainDemoStatePaintable = mainDemoStatePaintable;
        this.setCurrentStatePaintable(NullPaintable_getInstance());
        this.ownershipPaintable = ownershipPaintable;
        this.helpPaintableInterface = helpPaintableInterface;
      }
      return this;
   }
   virtual void setState(int state)
   {
        if (state == 0) {
            this.setCurrentStatePaintable(this.getMainDemoStatePaintable());
        } else if (state == 1) {
            this.setCurrentStatePaintable(this.helpPaintableInterface);
        } else {
            this.setCurrentStatePaintable(this.ownershipPaintable);
        }
   }
   virtual void paint(Graphics graphics)
   {
      Paintable jtemp1;
        jtemp1 = this.getCurrentStatePaintable();
        jtemp1.paint(graphics);
   }
   virtual Paintable getHelpPaintableInterface()
   {
        return this.helpPaintableInterface;
   }
   virtual void setCurrentStatePaintable(Paintable currentStatePaintable)
   {
        this.currentStatePaintable = currentStatePaintable;
   }
   virtual Paintable getCurrentStatePaintable()
   {
        return this.currentStatePaintable;
   }
   virtual Paintable getMainDemoStatePaintable()
   {
        return this.mainDemoStatePaintable;
   }
};


void BasicGameDemoPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


