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
import "CommonSeps"

public class IntPermutationVisitor : Visitor
{
public:
   int * data;
   StringMaker stringBuilder;

   void jfields_IntPermutationVisitor()
   {
    this.stringBuilder = (StringMaker { }).jinit_StringMaker_0();
   }
   IntPermutationVisitor jinit_IntPermutationVisitor_1(int * data)
   {
      jinit_Visitor_0();
      jfields_IntPermutationVisitor();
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
   virtual void print_1(int * data)
   {
        StringMaker stringBuilder;
        stringBuilder = (StringMaker { }).jinit_StringMaker_0();
        this.print_2((void *)(data), stringBuilder);
   }
   virtual void print_2(int * data, StringMaker stringBuilder)
   {
        CommonSeps commonSeps;
        int size;
        commonSeps = CommonSeps_getInstance();
        size = JR_len(data);
        { int i; for (i = 0; i < size; i++) {
            stringBuilder.appendint(data[JR_index((void *)(data), i)]);
            stringBuilder.append(commonSeps.SPACE);
        } }
        JR_println(JR_ofString(stringBuilder.toString()));
   }
};


void IntPermutationVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


