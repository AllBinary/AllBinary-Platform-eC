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
import "UpdateMyFontInterface"
import "DisplayInfoSingleton"
import "CanvasStrings"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Anchor"
import "Font"
import "Graphics"

//J2SEForJ2ME
public class AboutPaintable : Paintable
{
public:
   DisplayInfoSingleton displayInfoSingleton;
   JString ABOUT;
   JString * info;
   JString * developers;
   Paintable * paintableArray;
   MyFontProcessor myFontProcessor;
   int charHeight;
   int aboutBeginWidth;
   int * infoBeginWidth;
   int * developersBeginWidth;
   int anchor;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || Paintable::jimplements(jname);
   }

   void jfields_AboutPaintable()
   {
      CanvasStrings jtemp1;
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    jtemp1 = CanvasStrings_getInstance();
    this.ABOUT = jtemp1.ABOUT;
    this.paintableArray = ((Paintable *) JR_arrayOfRef(1, this));
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   AboutPaintable jinit_AboutPaintable_2(JString * info, JString * developers)
   {
      jinit_Paintable_0();
      jfields_AboutPaintable();
      {
        this.info = info;
        this.infoBeginWidth = ((int *) JR_newArray(sizeof(int), JR_len(this.info)));
        this.developers = developers;
        this.developersBeginWidth = ((int *) JR_newArray(sizeof(int), JR_len(this.developers)));
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        int infoSize;
        int size;
        font = graphics.getFont_0();
        this.charHeight = font.getHeight_0();
        this.aboutBeginWidth = (font.stringWidth_1_String(this.ABOUT) >> 1);
        infoSize = JR_len(this.info);
        { int index; for (index = 0; index < infoSize; index++) {
            this.infoBeginWidth[JR_index((void *)(this.infoBeginWidth), index)] = (font.stringWidth_1_String(this.info[JR_index((void *)(this.info), index)]) >> 1);
        } }
        size = JR_len(this.developers);
        { int index; for (index = 0; index < size; index++) {
            this.developersBeginWidth[JR_index((void *)(this.developersBeginWidth), index)] = (font.stringWidth_1_String(this.developers[JR_index((void *)(this.developers), index)]) >> 1);
        } }
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual Paintable * getPaintableArrayInstance()
   {
        return this.paintableArray;
   }
   virtual void paint(Graphics graphics)
   {
        int halfWidth;
        int infoSize;
        int size;
        this.myFontProcessor.process(graphics);
        halfWidth = this.displayInfoSingleton.getLastHalfWidth();
        graphics.drawString_4_Stringintintint(this.ABOUT, halfWidth - this.aboutBeginWidth, 2 * this.charHeight, this.anchor);
        infoSize = JR_len(this.info);
        { int index; for (index = 0; index < infoSize; index++) {
            graphics.drawString_4_Stringintintint(this.info[JR_index((void *)(this.info), index)], halfWidth - this.infoBeginWidth[JR_index((void *)(this.infoBeginWidth), index)], (4 + index) * this.charHeight, this.anchor);
        } }
        size = JR_len(this.developers);
        { int index; for (index = 0; index < size; index++) {
            graphics.drawString_4_Stringintintint(this.developers[JR_index((void *)(this.developers), index)], halfWidth - this.developersBeginWidth[JR_index((void *)(this.developersBeginWidth), index)], (5 + infoSize + index) * this.charHeight, this.anchor);
        } }
   }
};


void AboutPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AboutPaintable AboutPaintable_getInstance2(JString * info, JString * developers)
{
        return (AboutPaintable { }).jinit_AboutPaintable_2((void *)(info), (void *)(developers));
}


