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
import "BasicGameDemoPaintable"
import "ColorChangeListener"
import "ColorChangeEventHandler"
import "Paintable"
import "BasicColor"
import "AllBinaryEventObject"
import "MainGameDemoStatePaintable"
import "FormPaintable"
import "ScrollSelectionForm"
import "ABTextItem"
import "ABStringComponent"

public class GameScrollMenuPaintable : BasicGameDemoPaintable
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ColorChangeListener") || !strcmp(jname, "EventListenerInterface") || BasicGameDemoPaintable::jimplements(jname);
   }
   GameScrollMenuPaintable jinit_GameScrollMenuPaintable_4(Paintable mainDemoStatePaintable, Paintable ownershipPaintable, Paintable helpPaintableInterface, BasicColor basicColor)
   {
      ColorChangeEventHandler jtemp1;
      {
        jinit_BasicGameDemoPaintable_3(mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface);
        this.setColor(basicColor);
        jtemp1 = ColorChangeEventHandler_getInstance();
        jtemp1.addListenerInterface(this);
      }
      return this;
   }
   virtual void setState(int state)
   {
        this.setCurrentStatePaintable(this.getMainDemoStatePaintable());
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
   }
   virtual void setColor(BasicColor basicColor)
   {
      Paintable jtemp2;
        MainGameDemoStatePaintable mainGameDemoStatePaintable;
        FormPaintable formPaintable;
        ScrollSelectionForm scrollSelectionForm;
        ABTextItem item;
        ABStringComponent stringComponent;
        mainGameDemoStatePaintable = ((MainGameDemoStatePaintable)(this.getMainDemoStatePaintable()));
        formPaintable = ((FormPaintable)(mainGameDemoStatePaintable.getMenuPaintableInterface()));
        scrollSelectionForm = ((ScrollSelectionForm)(formPaintable.getForm()));
        jtemp2 = mainGameDemoStatePaintable.getOwnershipPaintableInterface();
        jtemp2.setBasicColorP(basicColor);
        scrollSelectionForm.setButtonBasicColor(basicColor);
        item = null;
        stringComponent = null;
        { int index; for (index = scrollSelectionForm.size() - 1; index >= 0; index--) {
            item = ((ABTextItem)(scrollSelectionForm.get_(index)));
            stringComponent = item.getLabelStringComponent();
            if (stringComponent != null) {
                stringComponent.setForegroundBasicColor(basicColor);
            }
        } }
   }
};


void GameScrollMenuPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


