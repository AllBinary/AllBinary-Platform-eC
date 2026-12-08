// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABCustomForm"
import "NullUtil"
import "StringUtil"
import "ABCustomItem"
import "BasicColorFactory"
import "CanvasStrings"
import "RectangleFactory"
import "Rectangle"
import "FormTypeFactory"
import "FormType"
import "BasicColor"
import "GPoint"

public class PaintableForm : ABCustomForm
{
public:
   CanvasStrings canvasStrings;
   Rectangle rectangle;
   int x;
   int y;
   FormType formType;

   void jfields_PaintableForm()
   {
      FormTypeFactory jtemp6;
    this.canvasStrings = CanvasStrings_getInstance();
    this.rectangle = (RectangleFactory_jclinit(), RectangleFactory_SINGLETON);
    jtemp6 = FormTypeFactory_getInstance();
    this.formType = jtemp6.NULL_FORM_TYPE;
   }
   PaintableForm jinit_PaintableForm_4(JString title, ABCustomItem * items, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ABCustomForm_4(title, (void *)(items), backgroundBasicColor, foregroundBasicColor);
        jfields_PaintableForm();
        this.setSelectedIndex(0);
      }
      return this;
   }
   virtual void init(Rectangle rectangle, FormType formType)
   {
        GPoint point;
        this.rectangle = rectangle;
        point = this.rectangle.getPoint();
        this.x = point.getX();
        this.y = point.getY();
        this.formType = formType;
   }
   virtual int getWidth()
   {
        return this.rectangle.getWidth();
   }
};

JObject PaintableForm_NULL_PAINTABLE_FORM;

void PaintableForm_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   PaintableForm_NULL_PAINTABLE_FORM = jtemp1.NULL_OBJECT;
}

PaintableForm PaintableForm_getNullPaintableForm()
{
      NullUtil jtemp2;
      StringUtil jtemp3;
      BasicColorFactory jtemp4;
      BasicColorFactory jtemp5;
        jtemp2 = NullUtil_getInstance();
        if ((PaintableForm_jclinit(), PaintableForm_NULL_PAINTABLE_FORM) == jtemp2.NULL_OBJECT) {
            jtemp3 = StringUtil_getInstance();
            jtemp4 = BasicColorFactory_getInstance();
            jtemp5 = BasicColorFactory_getInstance();
            PaintableForm_NULL_PAINTABLE_FORM = (PaintableForm { }).jinit_PaintableForm_4(jtemp3.EMPTY_STRING, (void *)(((ABCustomItem *) JR_newArray(sizeof(ABCustomItem), 0))), jtemp4.BLACK, jtemp5.WHITE);
        }
        return ((PaintableForm)((PaintableForm_jclinit(), PaintableForm_NULL_PAINTABLE_FORM)));
}


