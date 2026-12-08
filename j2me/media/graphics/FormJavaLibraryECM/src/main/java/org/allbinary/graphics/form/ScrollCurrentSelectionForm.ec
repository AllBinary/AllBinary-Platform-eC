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
import "ScrollSelectionForm"
import "UpdateMyFontInterface"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Processor"
import "ItemIndexDx"
import "ABCustomItem"
import "ItemPaintableFactory"
import "BasicColor"
import "FormTypeFactory"
import "VerticalFormProcessor"
import "VerticalItemIndexDx"
import "HorizontalFormProcessor"
import "HorizontalItemIndexDx"
import "TempHorizontalFormProcessor"
import "TempHorizontalItemIndexDx"
import "Rectangle"
import "FormType"
import "Graphics"

public class ScrollCurrentSelectionForm : ScrollSelectionForm
{
public:
   bool moveForSmallScreen;
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   Processor processor;
   ItemIndexDx preItemIndexDx;
   int dx;
   int dy;
   int maxWidth;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || ScrollSelectionForm::jimplements(jname);
   }

   void jfields_ScrollCurrentSelectionForm()
   {
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.processor = Processor_getInstance();
    this.preItemIndexDx = ItemIndexDx_getInstance();
    this.maxWidth = 0;
   }
   ScrollCurrentSelectionForm jinit_ScrollCurrentSelectionForm_8(JString title, ABCustomItem * items, ItemPaintableFactory formPaintableFactory, int border, int adjustedExtraBorder, bool moveForSmallScreen, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ScrollSelectionForm_7(title, (void *)(items), formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor);
        jfields_ScrollCurrentSelectionForm();
        this.moveForSmallScreen = moveForSmallScreen;
      }
      return this;
   }
   virtual void init(Rectangle rectangle, FormType formType)
   {
        FormTypeFactory formTypeFactory;
        ScrollSelectionForm::init(rectangle, formType);
        formTypeFactory = FormTypeFactory_getInstance();
        if (formType == formTypeFactory.TEMP_HORIZONTAL_FORM) {
            this.processor = (TempHorizontalFormProcessor { }).jinit_TempHorizontalFormProcessor_1(this);
            this.preItemIndexDx = (TempHorizontalItemIndexDx { }).jinit_TempHorizontalItemIndexDx_1(this);
        } else if (formType == formTypeFactory.HORIZONTAL_FORM) {
            this.processor = (HorizontalFormProcessor { }).jinit_HorizontalFormProcessor_1(this);
            this.preItemIndexDx = (HorizontalItemIndexDx { }).jinit_HorizontalItemIndexDx_1(this);
        } else if (formType == formTypeFactory.VERTICAL_CENTER_FORM) {
            this.processor = (VerticalFormProcessor { }).jinit_VerticalFormProcessor_1(this);
            this.preItemIndexDx = (VerticalItemIndexDx { }).jinit_VerticalItemIndexDx_1(this);
        } else if (formType == formTypeFactory.NULL_FORM_TYPE) {
        } else {
            this.logUtil.putF(formTypeFactory.UNK, this, this.commonStrings.INIT);
        }
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void processTempHorizontalForm()
   {
        this.dx = this.x - 30 + (this.rectangle.getWidth() >> 1);
        this.dy = this.y;
   }
   virtual void processHorizontalForm()
   {
        int size;
        int totalWidth;
        ABCustomItem item;
        size = this.size();
        totalWidth = 0;
        item = null;
        { int index; for (index = 0; index < size; index++) {
            item = this.get_(index);
            totalWidth += item.getMinimumWidth() + this.border;
        } }
        this.dx = this.x + (this.rectangle.getWidth() >> 1) - (totalWidth >> 1);
        this.dy = this.y + (this.rectangle.getHeight() >> 1);
        if (this.moveForSmallScreen) {
            int maxTitleHeight;
            maxTitleHeight = 175;
            if (this.dy < maxTitleHeight) {
                this.dy = maxTitleHeight;
            }
        }
   }
   virtual void processVerticalForm()
   {
        int totalHeight;
        int size;
        ABCustomItem item2;
        totalHeight = 0;
        size = this.size();
        item2 = null;
        { int index; for (index = 0; index < size; index++) {
            item2 = this.get_(index);
            if (this.maxWidth < item2.getMinimumWidth()) {
                this.maxWidth = item2.getMinimumWidth();
            }
            totalHeight += item2.getMinimumHeight() + this.border;
        } }
        this.dx = ((this.rectangle.getWidth() - this.maxWidth) / 2);
        if (this.size() > 0) {
            this.dy = this.y + ((this.rectangle.getHeight() - totalHeight) / 2);
            if (this.moveForSmallScreen) {
                int maxTitleHeight;
                maxTitleHeight = 175;
                if (this.dy < maxTitleHeight) {
                    this.dy = maxTitleHeight;
                }
            }
        } else {
            this.dy = this.y;
        }
   }
   virtual int getXTempHorizontalForm(int index, ABCustomItem item, int dx, int dy)
   {
        return this.getDiffX(item);
   }
   virtual int getXHorizontalForm(int index, ABCustomItem item, int dx, int dy)
   {
        return 0;
   }
   virtual int getXVerticalForm(int index, ABCustomItem item, int dx, int dy)
   {
        return this.getDiffX(item) + this.halfBorder;
   }
   virtual int getDiffX(ABCustomItem item)
   {
        return ((this.maxWidth - item.getMinimumWidth()) >> 1);
   }
   virtual int getDx()
   {
        return this.dx;
   }
   virtual int getDy()
   {
        return this.dy;
   }
   virtual void paint(Graphics graphics)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int delta;
            int deltaX;
            int deltaY;
            int size;
            FormTypeFactory formTypeFactory;
            ABCustomItem item;
            this.processor.process();
            delta = 0;
            deltaX = this.getDx();
            deltaY = this.getDy();
            size = this.size();
            formTypeFactory = FormTypeFactory_getInstance();
            item = null;
            { int index; for (index = 0; index < size; index++) {
                int diffX;
                item = this.get_(index);
                diffX = this.preItemIndexDx.getDx(index, item, this.dx, this.dy);
                if (index == this.getSelectedIndex()) {
                    delta = this.paintItem(graphics, index, item, deltaX + diffX, deltaY);
                    this.paintable.paint(graphics, index, deltaX + diffX, deltaY);
                } else {
                    delta = this.paintUnselectedItem(graphics, index, item, deltaX + diffX, deltaY);
                    this.paintable.paint(graphics, index, deltaX + diffX, deltaY);
                }
                if (this.formType == formTypeFactory.TEMP_HORIZONTAL_FORM) {
                } else if (this.formType == formTypeFactory.HORIZONTAL_FORM) {
                    deltaX = delta;
                } else if (this.formType == formTypeFactory.VERTICAL_CENTER_FORM) {
                    deltaY = delta;
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(formTypeFactory.UNK));
                }
            } }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void ScrollCurrentSelectionForm_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


