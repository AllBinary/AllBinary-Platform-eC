// Generated Code Do Not Modify
// package org.allbinary.logic.math.permutations
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Visitor"
import "StringMaker"
import "NullUtil"
import "TsUtil"
import "CommonSeps"

public class ObjectPermutationVisitor : Visitor
{
public:
   JObject * data;
   StringMaker stringBuilder;

   void jfields_ObjectPermutationVisitor()
   {
    this.stringBuilder = (StringMaker { }).jinit_StringMaker_0();
   }
   ObjectPermutationVisitor jinit_ObjectPermutationVisitor_1(JObject * data)
   {
      jinit_Visitor_0();
      jfields_ObjectPermutationVisitor();
      {
        this.data = data;
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
      NullUtil jtemp1;
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        this.print_2((void *)(this.data), this.stringBuilder);
        jtemp1 = NullUtil_getInstance();
        return jtemp1.NULL_OBJECT;
   }
   virtual void print_1(JObject * data)
   {
        StringMaker stringBuilder;
        stringBuilder = (StringMaker { }).jinit_StringMaker_0();
        this.print_2((void *)(data), stringBuilder);
   }
   virtual void print_2(JObject * data, StringMaker stringBuilder)
   {
      CommonSeps jtemp2;
        TsUtil tsUtil;
        int size;
        tsUtil = TsUtil_getInstance();
        size = JR_len(data);
        { int i; for (i = 0; i < size; i++) {
            stringBuilder.appendint(tsUtil.hashCode1(data[JR_index((void *)(data), i)]));
            jtemp2 = CommonSeps_getInstance();
            stringBuilder.append(jtemp2.SPACE);
        } }
        JR_println(JR_ofString(stringBuilder.toString()));
   }
};


void ObjectPermutationVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


