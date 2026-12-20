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
import "PaintableForm"
import "ItemPaintableFactory"
import "CommonStrings"
import "LogUtil"
import "ABCustomItem"
import "BasicColor"
import "NullUtil"
import "StringUtil"
import "BasicColorFactory"
import "RectangleCollisionUtil"
import "ItemIndexPaintable"
import "ItemIndexDx"
import "ItemPaintable"
import "FormTypeFactory"
import "ScrollSelectionFormTempHorizontalPaintable"
import "ScrollSelectionFormTempHorizontalDx"
import "ScrollSelectionFormVerticalPaintable"
import "ScrollSelectionFormVericalDx"
import "ScrollSelectionFormHorizontalPaintable"
import "ScrollSelectionFormHorizontalDx"
import "Rectangle"
import "FormType"
import "Graphics"
import "GPoint"
import "CommonLabels"
import "StringMaker"
import "CommonSeps"
import "Canvas"

public class ScrollSelectionForm : PaintableForm
{
public:
   RectangleCollisionUtil rectangleCollisionUtil;
   int border;
   int halfBorder;
   BasicColor buttonBasicColor;
   ItemIndexPaintable scrollSelectionFormFormTypeItemIndexPaintable;
   ItemIndexDx formTypeItemIndexDx;
   ItemPaintable paintable;
   int adjustedExtraBorder;

   void jfields_ScrollSelectionForm()
   {
    this.rectangleCollisionUtil = RectangleCollisionUtil_getInstance();
    this.scrollSelectionFormFormTypeItemIndexPaintable = ItemIndexPaintable_getInstance();
    this.formTypeItemIndexDx = ItemIndexDx_getInstance();
    this.paintable = ItemPaintableFactory_getInstance();
   }
   ScrollSelectionForm jinit_ScrollSelectionForm_7(JString title, ABCustomItem * items, ItemPaintableFactory formPaintableFactory, int border, int adjustedExtraBorder, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_PaintableForm_4(title, (void *)(items), backgroundBasicColor, foregroundBasicColor);
        jfields_ScrollSelectionForm();
        this.adjustedExtraBorder = adjustedExtraBorder;
        this.buttonBasicColor = foregroundBasicColor;
        this.border = border;
        this.halfBorder = (border >> 1);
        this.paintable = formPaintableFactory.getInstanceItemPaintable(this);
      }
      return this;
   }
   virtual void init(Rectangle rectangle, FormType formType)
   {
        FormTypeFactory formTypeFactory;
        PaintableForm::init(rectangle, formType);
        formTypeFactory = FormTypeFactory_getInstance();
        if (formType == formTypeFactory.HORIZONTAL_FORM) {
            this.scrollSelectionFormFormTypeItemIndexPaintable = (ScrollSelectionFormHorizontalPaintable { }).jinit_ScrollSelectionFormHorizontalPaintable_1(this);
            this.formTypeItemIndexDx = (ScrollSelectionFormHorizontalDx { }).jinit_ScrollSelectionFormHorizontalDx_1(this);
        } else if (formType == formTypeFactory.VERTICAL_CENTER_FORM) {
            this.scrollSelectionFormFormTypeItemIndexPaintable = (ScrollSelectionFormVerticalPaintable { }).jinit_ScrollSelectionFormVerticalPaintable_1(this);
            this.formTypeItemIndexDx = (ScrollSelectionFormVericalDx { }).jinit_ScrollSelectionFormVericalDx_1(this);
        } else if (formType == formTypeFactory.TEMP_HORIZONTAL_FORM) {
            this.scrollSelectionFormFormTypeItemIndexPaintable = (ScrollSelectionFormTempHorizontalPaintable { }).jinit_ScrollSelectionFormTempHorizontalPaintable_1(this);
            this.formTypeItemIndexDx = (ScrollSelectionFormTempHorizontalDx { }).jinit_ScrollSelectionFormTempHorizontalDx_1(this);
        } else if (formType == formTypeFactory.NULL_FORM_TYPE) {
        } else {
            JR_throw((Exception { }).jinit_Exception_1(formTypeFactory.UNK));
        }
   }
   virtual int paintItemHorizontal(Graphics graphics, int index, ABCustomItem item, int x, int y)
   {
        int width;
        width = item.getMinimumWidth();
        return x + width + this.border;
   }
   virtual int paintItemVertical(Graphics graphics, int index, ABCustomItem item, int x, int y)
   {
        int height;
        height = item.getMinimumHeight();
        return y + height + this.border;
   }
   virtual int paintItemTempHorizontal(Graphics graphics, int index, ABCustomItem item, int x, int y)
   {
        return 0;
   }
   virtual int getSelectedIndexForPointHorizontalDx(int index, ABCustomItem item, int dx, int dy)
   {
        return dx - this.halfBorder;
   }
   virtual int getSelectedIndexForPointVerticalDx(int index, ABCustomItem item, int dx, int dy)
   {
        return dx + this.getDiffX(item);
   }
   virtual int getSelectedIndexForPointTempHorizontalDx(int index, ABCustomItem item, int dx, int dy)
   {
        return dx + this.getDiffX(item);
   }
   virtual int append(ABCustomItem item)
   {
        return PaintableForm::append(item);
   }
   virtual ABCustomItem getSelectedItem(GPoint point)
   {
        int index;
        index = this.getSelectedIndexForPoint(point);
        if (index != -1) {
            return this.get_(index);
        } else {
            return ABCustomItem_getNullInstance();
        }
   }
   virtual int getItemIndex(ABCustomItem item)
   {
        ABCustomItem nextItem;
        int size;
        nextItem = null;
        size = this.size();
        { int index; for (index = 0; index < size; index++) {
            nextItem = ((ABCustomItem)(this.get_(index)));
            if (nextItem == item) {
                return index;
            }
        } }
        return -1;
   }
   virtual int getStartIndex()
   {
        return 0;
   }
   virtual int getSelectedIndexForPoint(GPoint point)
   {
      CommonSeps jtemp11;
      CommonSeps jtemp12;
        int start;
        int size;
        int dx;
        int dy;
        FormTypeFactory formTypeFactory;
        CommonLabels commonLabels;
        StringMaker stringBuffer;
        ABCustomItem item;
        int width;
        int height;
        int diffX;
        start = this.getStartIndex();
        size = this.size();
        dx = this.getDx();
        dy = this.getDy();
        formTypeFactory = FormTypeFactory_getInstance();
        commonLabels = CommonLabels_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(commonLabels.START_LABEL);
        stringBuffer.appendint(start);
        jtemp11 = CommonSeps_getInstance();
        stringBuffer.append(jtemp11.SPACE);
        stringBuffer.append(commonLabels.TOTAL_LABEL);
        stringBuffer.appendint(size);
        this.logUtil.putF(stringBuffer.toString(), this, (ScrollSelectionForm_jclinit(), ScrollSelectionForm_GET_SELECTED_INDEX));
        item = null;
        width = 0;
        height = 0;
        diffX = 0;
        { int index; for (index = start; index < size; index++) {
            item = this.get_(index);
            width = item.getMinimumWidth();
            height = item.getMinimumHeight();
            diffX = this.formTypeItemIndexDx.getDx(index, item, dx, dy);
            if (this.rectangleCollisionUtil.isInside(diffX, dy - this.halfBorder, diffX + width + this.border, dy + height + this.halfBorder + 1, point.getX(), point.getY())) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(commonLabels.ITEM_LABEL);
                stringBuffer.append(item.getLabel());
                jtemp12 = CommonSeps_getInstance();
                stringBuffer.append(jtemp12.SPACE);
                stringBuffer.append(commonLabels.INDEX_LABEL);
                stringBuffer.appendint(index);
                this.logUtil.putF(stringBuffer.toString(), this, (ScrollSelectionForm_jclinit(), ScrollSelectionForm_GET_SELECTED_INDEX));
                return index;
            }
            if (this.formType == formTypeFactory.HORIZONTAL_FORM) {
                dx = dx + width + this.border;
                if (dx > this.rectangle.getMaxX()) {
                    break;
                }
            } else if (this.formType == formTypeFactory.VERTICAL_CENTER_FORM) {
                dy = dy + height + this.border;
                if (dy > this.rectangle.getMaxY()) {
                    break;
                }
            } else if (this.formType == formTypeFactory.NULL_FORM_TYPE) {
            } else {
                JR_throw((Exception { }).jinit_Exception_1(formTypeFactory.UNK));
            }
        } }
        return -1;
   }
   virtual int processInputKey(int gameKeyCode)
   {
        FormTypeFactory formTypeFactory;
        int index;
        int max;
        formTypeFactory = FormTypeFactory_getInstance();
        if (this.size() == 0) {
            return -1;
        }
        index = this.getSelectedIndex();
        if (this.formType == formTypeFactory.HORIZONTAL_FORM || this.formType == formTypeFactory.TEMP_HORIZONTAL_FORM) {
            if (gameKeyCode == (Canvas_jclinit(), Canvas_RIGHT)) {
                index++;
            } else if (gameKeyCode == (Canvas_jclinit(), Canvas_LEFT)) {
                index--;
            }
        } else if (this.formType == formTypeFactory.VERTICAL_CENTER_FORM) {
            if (gameKeyCode == (Canvas_jclinit(), Canvas_DOWN)) {
                index++;
            } else if (gameKeyCode == (Canvas_jclinit(), Canvas_UP)) {
                index--;
            }
        } else if (this.formType == formTypeFactory.NULL_FORM_TYPE) {
        } else {
            JR_throw((Exception { }).jinit_Exception_1(formTypeFactory.UNK));
        }
        max = this.size() - 1;
        if (index < 0) {
            this.setSelectedIndex(0);
        } else if (index > max) {
            this.setSelectedIndex(max);
        } else {
            this.setSelectedIndex(index);
        }
        return -1;
   }
   virtual bool isInForm(GPoint point)
   {
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringUtil jtemp16;
        if (this.rectangleCollisionUtil.isInside(this.x, this.y - this.halfBorder, this.rectangle.getMaxX() + this.border, this.rectangle.getMaxY() + this.border, point.getX(), point.getY())) {
            jtemp16 = StringUtil_getInstance();
            jtemp15 = (StringMaker { }).jinit_StringMaker_0();
            jtemp14 = jtemp15.append(jtemp16.toString1(point));
            jtemp13 = jtemp14.append((ScrollSelectionForm_jclinit(), ScrollSelectionForm_INSIDE_FORM));
            this.logUtil.putF(jtemp13.toString(), this, (ScrollSelectionForm_jclinit(), ScrollSelectionForm_IS_IN_FORM));
            return true;
        }
        return false;
   }
   virtual int paintItem(Graphics graphics, int index, ABCustomItem item, int x, int y)
   {
      BasicColor jtemp17;
        int width;
        int height;
        int adjustedBorder;
        item.paintXY(graphics, x, y);
        width = item.getMinimumWidth();
        height = item.getMinimumHeight();
        jtemp17 = this.getButtonBasicColor();
        graphics.setColor_1_int(jtemp17.intValue());
        adjustedBorder = 3;
        graphics.drawRect_4_intintintint(x - this.halfBorder - adjustedBorder, y - this.halfBorder - adjustedBorder, width + this.border + this.adjustedExtraBorder, height + this.border + this.adjustedExtraBorder);
        return this.scrollSelectionFormFormTypeItemIndexPaintable.paint(graphics, index, item, x, y);
   }
   virtual int paintUnselectedItem(Graphics graphics, int index, ABCustomItem item, int x, int y)
   {
      BasicColor jtemp18;
        jtemp18 = this.getButtonBasicColor();
        graphics.setColor_1_int(jtemp18.intValue());
        item.paintUnselected(graphics, x, y);
        return this.scrollSelectionFormFormTypeItemIndexPaintable.paint(graphics, index, item, x, y);
   }
   virtual int getDiffX(ABCustomItem item)
   {
        return 0;
   }
   virtual int getDx()
   {
        return this.x;
   }
   virtual int getDy()
   {
        return this.y;
   }
   virtual void setButtonBasicColor(BasicColor buttonBasicColor)
   {
        this.buttonBasicColor = buttonBasicColor;
   }
   BasicColor getButtonBasicColor()
   {
        return this.buttonBasicColor;
   }
};

JObject ScrollSelectionForm_NULL_SCROLL_SELECTION_FORM;
JObject ScrollSelectionForm_NULL_SCROLL_SELECTION_HORIZONTAL_FORM;
JString ScrollSelectionForm_INSIDE_FORM;
JString ScrollSelectionForm_IS_IN_FORM;
JString ScrollSelectionForm_GET_SELECTED_INDEX;

void ScrollSelectionForm_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
      NullUtil jtemp6;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   ScrollSelectionForm_NULL_SCROLL_SELECTION_FORM = jtemp1.NULL_OBJECT;
   jtemp6 = NullUtil_getInstance();
    
   ScrollSelectionForm_NULL_SCROLL_SELECTION_HORIZONTAL_FORM = jtemp6.NULL_OBJECT;
   
   ScrollSelectionForm_INSIDE_FORM = JR_lit(" inside form");
   
   ScrollSelectionForm_IS_IN_FORM = JR_lit("isInForm");
   
   ScrollSelectionForm_GET_SELECTED_INDEX = JR_lit("getSelectedIndexForPoint");
}

PaintableForm ScrollSelectionForm_createForm(JString title, ABCustomItem * items, ItemPaintableFactory formPaintableFactory, int border, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (formPaintableFactory == ItemPaintableFactory_getInstance()) {
                { PaintableForm jreturnValue = (ScrollSelectionForm { }).jinit_ScrollSelectionForm_7(title, (void *)(items), formPaintableFactory, border, -3, backgroundBasicColor, foregroundBasicColor); JR_pop(&jtry1); return jreturnValue; }
            } else {
                CommonStrings commonStrings;
                LogUtil logUtil;
                commonStrings = CommonStrings_getInstance();
                logUtil = LogUtil_getInstance();
                logUtil.putF(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION);
                { PaintableForm jreturnValue = PaintableForm_getNullPaintableForm(); JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            LogUtil logUtil;
            commonStrings = CommonStrings_getInstance();
            logUtil = LogUtil_getInstance();
            logUtil.put(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION, e);
            return PaintableForm_getNullPaintableForm();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

ScrollSelectionForm ScrollSelectionForm_getNullScrollSelectionForm()
{
      NullUtil jtemp2;
      StringUtil jtemp3;
      BasicColorFactory jtemp4;
      BasicColorFactory jtemp5;
        jtemp2 = NullUtil_getInstance();
        if ((ScrollSelectionForm_jclinit(), ScrollSelectionForm_NULL_SCROLL_SELECTION_FORM) == jtemp2.NULL_OBJECT) {
            jtemp3 = StringUtil_getInstance();
            jtemp4 = BasicColorFactory_getInstance();
            jtemp5 = BasicColorFactory_getInstance();
            ScrollSelectionForm_NULL_SCROLL_SELECTION_FORM = ScrollSelectionForm_createForm(jtemp3.EMPTY_STRING, (void *)(((ABCustomItem *) JR_newArray(sizeof(ABCustomItem), 0))), ItemPaintableFactory_getInstance(), 0, jtemp4.BLACK, jtemp5.WHITE);
        }
        return ((ScrollSelectionForm)((ScrollSelectionForm_jclinit(), ScrollSelectionForm_NULL_SCROLL_SELECTION_FORM)));
}

ScrollSelectionForm ScrollSelectionForm_getNullScrollSelectionFormHorizontal()
{
      NullUtil jtemp7;
      StringUtil jtemp8;
      BasicColorFactory jtemp9;
      BasicColorFactory jtemp10;
        jtemp7 = NullUtil_getInstance();
        if ((ScrollSelectionForm_jclinit(), ScrollSelectionForm_NULL_SCROLL_SELECTION_HORIZONTAL_FORM) == jtemp7.NULL_OBJECT) {
            jtemp8 = StringUtil_getInstance();
            jtemp9 = BasicColorFactory_getInstance();
            jtemp10 = BasicColorFactory_getInstance();
            ScrollSelectionForm_NULL_SCROLL_SELECTION_HORIZONTAL_FORM = ScrollSelectionForm_createForm(jtemp8.EMPTY_STRING, (void *)(((ABCustomItem *) JR_newArray(sizeof(ABCustomItem), 0))), ItemPaintableFactory_getInstance(), 0, jtemp9.BLACK, jtemp10.WHITE);
        }
        return ((ScrollSelectionForm)((ScrollSelectionForm_jclinit(), ScrollSelectionForm_NULL_SCROLL_SELECTION_HORIZONTAL_FORM)));
}


