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
import "ItemPaintableFactory"
import "ABCustomItem"
import "Rectangle"
import "FormType"
import "BasicColor"
import "NullPaintable"
import "Paintable"
import "ItemIndexPaintable"
import "BasicColorFactory"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "J2MEUtil"
import "MultipleScrollSelectionFormRectPaintable"
import "Graphics"
import "FormTypeFactory"
import "MultipleScrollSelectionFormVerticalPaintable"
import "MultipleScrollSelectionFormHorizontalPaintable"
import "Font"
import "PreLogUtil"
import "StringMaker"

public class MultipleScrollSelectionHorizontalForm : ScrollSelectionForm
{
public:
   Paintable rectPaintable;
   ItemIndexPaintable multipleScrollSelectionHorizontalFormTypeItemIndexPaintable;
   int backgroundColor;
   MyFontProcessor myFontProcessor;
   bool logged;
   int fontHeight;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || ScrollSelectionForm::jimplements(jname);
   }

   void jfields_MultipleScrollSelectionHorizontalForm()
   {
      BasicColorFactory jtemp1;
    this.rectPaintable = NullPaintable_getInstance();
    this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = ItemIndexPaintable_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.backgroundColor = jtemp1.TRANSPARENT_GREY.intValue();
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.logged = false;
    this.fontHeight = 0;
   }
   MultipleScrollSelectionHorizontalForm jinit_MultipleScrollSelectionHorizontalForm_6(JString title, ABCustomItem * items, ItemPaintableFactory formPaintableFactory, int border, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ScrollSelectionForm_7(title, (void *)(items), formPaintableFactory, border, 3, backgroundBasicColor, foregroundBasicColor);
        jfields_MultipleScrollSelectionHorizontalForm();
        if (J2MEUtil_isJ2ME() || J2MEUtil_isHTML()) {
        } else {
            this.rectPaintable = (MultipleScrollSelectionFormRectPaintable { }).jinit_MultipleScrollSelectionFormRectPaintable_1(this);
        }
      }
      return this;
   }
   virtual void fillRect(Graphics graphics)
   {
        graphics.setColor_1_int(this.backgroundColor);
        graphics.fillRect_4_intintintint(this.x, this.y, this.rectangle.getWidth(), this.rectangle.getHeight());
   }
   virtual void init(Rectangle rectangle, FormType formType)
   {
        FormTypeFactory formTypeFactory;
        ScrollSelectionForm::init(rectangle, formType);
        formTypeFactory = FormTypeFactory_getInstance();
        if (formType == formTypeFactory.HORIZONTAL_FORM) {
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = (MultipleScrollSelectionFormHorizontalPaintable { }).jinit_MultipleScrollSelectionFormHorizontalPaintable_1(this);
        } else if (formType == formTypeFactory.VERTICAL_CENTER_FORM) {
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = (MultipleScrollSelectionFormVerticalPaintable { }).jinit_MultipleScrollSelectionFormVerticalPaintable_1(this);
        } else if (formType == formTypeFactory.NULL_FORM_TYPE) {
        } else {
            JR_throw((Exception { }).jinit_Exception_1(formTypeFactory.UNK));
        }
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual int paintHorizontal(Graphics graphics, int index, ABCustomItem item, int dx, int dy)
   {
        int dx2;
        dx2 = this.paintItem(graphics, index, item, dx, dy) + this.border;
        this.paintable.paint(graphics, index, dx, dy);
        dx = dx2;
        return dx;
   }
   virtual int paintVertical(Graphics graphics, int index, ABCustomItem item, int dx, int dy)
   {
        this.paintItem(graphics, index, item, dx, dy);
        this.paintable.paint(graphics, index, dx, dy);
        return dx;
   }
   virtual int getStartIndex()
   {
        return this.getSelectedIndex();
   }
   virtual void paint(Graphics graphics)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int start;
            int size;
            int dx;
            int dy;
            ABCustomItem item;
            this.myFontProcessor.process(graphics);
            start = this.getStartIndex();
            size = this.size();
            dx = this.x;
            dy = this.y;
            this.rectPaintable.paint(graphics);
            graphics.drawString_4_Stringintintint(this.getTitle(), this.x, this.y - this.fontHeight, 0);
            item = null;
            { int index; for (index = start; index < size; index++) {
                item = this.get_(index);
                if (dx >= this.rectangle.getMaxX()) {
                    if (this.logged) {
                    } else {
                        this.logged = 1;
                        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
                        jtemp3 = jtemp4.append(JR_lit("painting beyond maxx: "));
                        jtemp2 = jtemp3.appendint(this.rectangle.getMaxX());
                        PreLogUtil_put(jtemp2.toString(), this, this.canvasStrings.PAINT);
                    }
                }
                dx = this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable.paint(graphics, index, item, dx, dy);
            } }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_put(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void MultipleScrollSelectionHorizontalForm_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ScrollSelectionForm MultipleScrollSelectionHorizontalForm_createForm_7(JString title, ABCustomItem * items, Rectangle rectangle, FormType formType, int border, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
{
        ScrollSelectionForm scrollSelectionForm;
        scrollSelectionForm = (MultipleScrollSelectionHorizontalForm { }).jinit_MultipleScrollSelectionHorizontalForm_6(title, (void *)(items), ItemPaintableFactory_getInstance(), border, backgroundBasicColor, foregroundBasicColor);
        scrollSelectionForm.init(rectangle, formType);
        return scrollSelectionForm;
}


