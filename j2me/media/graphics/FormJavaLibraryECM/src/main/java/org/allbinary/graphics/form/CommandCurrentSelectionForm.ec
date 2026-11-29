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
// package org.allbinary.graphics.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ScrollCurrentSelectionForm"
import "UpdateMyFontInterface"
import "Animation"
import "ItemPaintableFactory"
import "ABCustomItem"
import "BasicColor"
import "Graphics"
import "NullAnimationFactory"
import "BasicColorFactory"
import "J2MEUtil"
import "RectangleFilledAdjustedAnimation"
import "RectangleAdjustedAnimation"
import "CommandTextItem"
import "Command"

public class CommandCurrentSelectionForm : ScrollCurrentSelectionForm
{
public:
   Animation * selectedAnimationArray;
   Animation * unSelectedAnimationArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || ScrollCurrentSelectionForm::jimplements(jname);
   }

   void jfields_CommandCurrentSelectionForm()
   {
    this.selectedAnimationArray = ((Animation *) JR_newArray(sizeof(Animation), 16));
    this.unSelectedAnimationArray = ((Animation *) JR_newArray(sizeof(Animation), 16));
   }
   CommandCurrentSelectionForm jinit_CommandCurrentSelectionForm_6(JString title, ABCustomItem * items, int border, bool moveForSmallScreen, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ScrollCurrentSelectionForm_8(title, items, ItemPaintableFactory_getInstance(), border, -3, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor);
        jfields_CommandCurrentSelectionForm();
        this.initAnimations();
        this.addAll(items);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        this.updateAll(graphics, this.getAllitems());
        ScrollCurrentSelectionForm::updateMeasurement(graphics);
   }
   void initAnimations()
   {
      int jtemp2;
      int jtemp3;
        Animation nullAnimation;
        
        nullAnimation = NullAnimationFactory_getFactoryInstance().getInstance1(0);
        index--; jtemp2 = index;
        { int index; for (index = JR_len(this.selectedAnimationArray); jtemp2 >= 0; ) {
            this.selectedAnimationArray[index] = nullAnimation;
        } }
        index--; jtemp3 = index;
        { int index; for (index = JR_len(this.unSelectedAnimationArray); jtemp3 >= 0; ) {
            this.unSelectedAnimationArray[index] = nullAnimation;
        } }
   }
   void addAll(ABCustomItem * items)
   {
      int jtemp4;
        index--; jtemp4 = index;
        { int index; for (index = JR_len(items); jtemp4 >= 0; ) {
            this.addAt(index, items[index]);
        } }
   }
   void addAt(int index, ABCustomItem item)
   {
        BasicColorFactory basicColorFactory;
        BasicColor buttonColor;
        BasicColor selectedButtonColor;
        int width;
        int height;
        int adjustedBorder;
        int offset;
        int rectWidth;
        int rectHeight;
        basicColorFactory = BasicColorFactory_getInstance();
        buttonColor = basicColorFactory.TRANSPARENT_GREY;
        selectedButtonColor = basicColorFactory.TRANSPARENT_RED;
        width = item.getMinimumWidth();
        height = item.getMinimumHeight();
        adjustedBorder = 3;
        offset = -(this.halfBorder + adjustedBorder);
        rectWidth = width + this.border - adjustedBorder;
        rectHeight = height + this.border - adjustedBorder;
        if (J2MEUtil_isJ2ME() || J2MEUtil_isHTML()) {
            this.selectedAnimationArray[index] = (RectangleAdjustedAnimation { }).jinit_RectangleAdjustedAnimation_5(rectWidth, rectHeight, offset, offset, selectedButtonColor);
        } else {
            this.selectedAnimationArray[index] = (RectangleFilledAdjustedAnimation { }).jinit_RectangleFilledAdjustedAnimation_5(rectWidth, rectHeight, offset, offset, selectedButtonColor);
        }
        adjustedBorder = 4;
        if (J2MEUtil_isJ2ME() || J2MEUtil_isHTML()) {
            this.unSelectedAnimationArray[index] = (RectangleAdjustedAnimation { }).jinit_RectangleAdjustedAnimation_5(rectWidth, rectHeight, offset, offset, buttonColor);
        } else {
            this.unSelectedAnimationArray[index] = (RectangleFilledAdjustedAnimation { }).jinit_RectangleFilledAdjustedAnimation_5(rectWidth, rectHeight, offset, offset, buttonColor);
        }
   }
   void updateAll(Graphics graphics, ABCustomItem * items)
   {
      int jtemp5;
        index--; jtemp5 = index;
        { int index; for (index = JR_len(items); jtemp5 >= 0; ) {
            items[index].preMeasurement(graphics);
            this.updateAt(index, items[index]);
        } }
   }
   void updateAt(int index, ABCustomItem item)
   {
        BasicColorFactory basicColorFactory;
        BasicColor buttonColor;
        BasicColor selectedButtonColor;
        int width;
        int height;
        int adjustedBorder;
        int offset;
        int rectWidth;
        int rectHeight;
        basicColorFactory = BasicColorFactory_getInstance();
        buttonColor = basicColorFactory.TRANSPARENT_GREY;
        selectedButtonColor = basicColorFactory.TRANSPARENT_RED;
        width = item.getMinimumWidth();
        height = item.getMinimumHeight();
        adjustedBorder = 3;
        offset = -(this.halfBorder + adjustedBorder);
        rectWidth = width + this.border - adjustedBorder;
        rectHeight = height + this.border - adjustedBorder;
        if (J2MEUtil_isJ2ME() || J2MEUtil_isHTML()) {
            RectangleAdjustedAnimation rectangleAdjustedAnimation;
            rectangleAdjustedAnimation = ((RectangleAdjustedAnimation)(this.selectedAnimationArray[index]));
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(selectedButtonColor);
        } else {
            RectangleFilledAdjustedAnimation rectangleAdjustedAnimation;
            rectangleAdjustedAnimation = ((RectangleFilledAdjustedAnimation)(this.selectedAnimationArray[index]));
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(selectedButtonColor);
        }
        adjustedBorder = 4;
        if (J2MEUtil_isJ2ME() || J2MEUtil_isHTML()) {
            RectangleAdjustedAnimation rectangleAdjustedAnimation;
            rectangleAdjustedAnimation = ((RectangleAdjustedAnimation)(this.unSelectedAnimationArray[index]));
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(buttonColor);
        } else {
            RectangleFilledAdjustedAnimation rectangleAdjustedAnimation;
            rectangleAdjustedAnimation = ((RectangleFilledAdjustedAnimation)(this.unSelectedAnimationArray[index]));
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(buttonColor);
        }
   }
   virtual Command getSelectedCommand()
   {
        int index;
        CommandTextItem commandTextItem;
        index = ScrollCurrentSelectionForm::getSelectedIndex();
        commandTextItem = ((CommandTextItem)(this.get_(index)));
        return commandTextItem.getCommand();
   }
   virtual int append(ABCustomItem item)
   {
        int result;
        result = ScrollCurrentSelectionForm::append(item);
        this.addAt(result, item);
        return result;
   }
   virtual void delete_(int itemNum)
   {
        ScrollCurrentSelectionForm::delete_(itemNum);
   }
   virtual void deleteAll()
   {
        this.initAnimations();
        ScrollCurrentSelectionForm::deleteAll();
   }
   virtual void insert(int itemNum, ABCustomItem item)
   {
        ScrollCurrentSelectionForm::insert(itemNum, item);
   }
   virtual void set_(int itemNum, ABCustomItem item)
   {
        ScrollCurrentSelectionForm::set_(itemNum, item);
   }
   virtual void paint(Graphics graphics)
   {
        this.myFontProcessor.process(graphics);
        ScrollCurrentSelectionForm::paint(graphics);
   }
   virtual int paintItem(Graphics graphics, int index, ABCustomItem item, int x, int y)
   {
        this.selectedAnimationArray[index].paintXY(graphics, x, y);
        return ScrollCurrentSelectionForm::paintItem(graphics, index, item, x, y);
   }
   virtual int paintUnselectedItem(Graphics graphics, int index, ABCustomItem item, int x, int y)
   {
        this.unSelectedAnimationArray[index].paintXY(graphics, x, y);
        return ScrollCurrentSelectionForm::paintUnselectedItem(graphics, index, item, x, y);
   }
};


void CommandCurrentSelectionForm_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


