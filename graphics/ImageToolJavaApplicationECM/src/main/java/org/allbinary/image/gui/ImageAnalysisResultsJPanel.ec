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
// package org.allbinary.image.gui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "ImageAnalysisResults"
import "JLabel"
import "JTextField"
import "JComboBox"
import "DefaultComboBoxModel"
import "CommonPhoneStrings"
import "GroupLayout"
import "LayoutStyle"
import "ImageColorRangeResults"
import "ImageColorResults"

public class ImageAnalysisResultsJPanel : JPanel
{
public:
   JTextField avgBlueJTextField;
   JTextField avgGreenJTextField;
   JTextField avgRedJTextField;
   JComboBox jComboBox1;
   JLabel jLabel1;
   JLabel jLabel10;
   JLabel jLabel11;
   JLabel jLabel12;
   JLabel jLabel13;
   JLabel jLabel2;
   JLabel jLabel3;
   JLabel jLabel4;
   JLabel jLabel5;
   JLabel jLabel6;
   JLabel jLabel7;
   JLabel jLabel8;
   JLabel jLabel9;
   JTextField matchingPixelsJTextField;
   JTextField maxBlueJTextField;
   JTextField maxGreenJTextField;
   JTextField maxRedJTextField;
   JTextField minBlueJTextField;
   JTextField minGreenJTextField;
   JTextField minRedJTextField;
   JTextField percentMatchingJTextField;
   JTextField totalPixelsJTextField;
   ImageAnalysisResultsJPanel jinit_ImageAnalysisResultsJPanel_1(ImageAnalysisResults * imageAnalysisResultsArray)
   {
      jinit_JPanel_0();
      {
        ImageAnalysisResults imageAnalysisResults;
        this.initComponents();
        imageAnalysisResults = imageAnalysisResultsArray[0];
        this.updateImageColorRangeResults(imageAnalysisResults);
      }
      return this;
   }
   void initComponents()
   {
      CommonPhoneStrings jtemp1;
        GroupLayout layout;
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        this.jLabel3 = (JLabel { }).jinit_JLabel_0();
        this.percentMatchingJTextField = (JTextField { }).jinit_JTextField_0();
        this.totalPixelsJTextField = (JTextField { }).jinit_JTextField_0();
        this.matchingPixelsJTextField = (JTextField { }).jinit_JTextField_0();
        this.jComboBox1 = (JComboBox { }).jinit_JComboBox_0();
        this.jLabel4 = (JLabel { }).jinit_JLabel_0();
        this.jLabel5 = (JLabel { }).jinit_JLabel_0();
        this.jLabel6 = (JLabel { }).jinit_JLabel_0();
        this.jLabel7 = (JLabel { }).jinit_JLabel_0();
        this.avgRedJTextField = (JTextField { }).jinit_JTextField_0();
        this.avgGreenJTextField = (JTextField { }).jinit_JTextField_0();
        this.avgBlueJTextField = (JTextField { }).jinit_JTextField_0();
        this.minGreenJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel8 = (JLabel { }).jinit_JLabel_0();
        this.jLabel9 = (JLabel { }).jinit_JLabel_0();
        this.jLabel10 = (JLabel { }).jinit_JLabel_0();
        this.minRedJTextField = (JTextField { }).jinit_JTextField_0();
        this.minBlueJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel11 = (JLabel { }).jinit_JLabel_0();
        this.jLabel12 = (JLabel { }).jinit_JLabel_0();
        this.jLabel13 = (JLabel { }).jinit_JLabel_0();
        this.maxRedJTextField = (JTextField { }).jinit_JTextField_0();
        this.maxGreenJTextField = (JTextField { }).jinit_JTextField_0();
        this.maxBlueJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel1.setText(JR_lit("Matching Pixels:"));
        this.jLabel2.setText(JR_lit("Total Pixels:"));
        this.jLabel3.setText(JR_lit("Percent Matching:"));
        this.percentMatchingJTextField.setEditable(false);
        this.totalPixelsJTextField.setEditable(false);
        this.matchingPixelsJTextField.setEditable(false);
        jtemp1 = CommonPhoneStrings_getInstance();
        this.jComboBox1.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1((void *)(((JString *) JR_arrayOfRef(1, jtemp1.ONE)))));
        this.jComboBox1.setEnabled(false);
        this.jLabel4.setText(JR_lit("Image:"));
        this.jLabel5.setText(JR_lit("Average Red:"));
        this.jLabel6.setText(JR_lit("Average Green:"));
        this.jLabel7.setText(JR_lit("Average Blue:"));
        this.avgRedJTextField.setEditable(false);
        this.avgGreenJTextField.setEditable(false);
        this.avgBlueJTextField.setEditable(false);
        this.minGreenJTextField.setEditable(false);
        this.jLabel8.setText(JR_lit("Min Red:"));
        this.jLabel9.setText(JR_lit("Min Green:"));
        this.jLabel10.setText(JR_lit("Min Blue:"));
        this.minRedJTextField.setEditable(false);
        this.minBlueJTextField.setEditable(false);
        this.jLabel11.setText(JR_lit("Max Red:"));
        this.jLabel12.setText(JR_lit("Max Green:"));
        this.jLabel13.setText(JR_lit("Max Blue:"));
        this.maxRedJTextField.setEditable(false);
        this.maxGreenJTextField.setEditable(false);
        this.maxBlueJTextField.setEditable(false);
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jLabel3).addComponent(this.jLabel2).addComponent(this.jLabel1).addComponent(this.jLabel5).addComponent(this.jLabel6).addComponent(this.jLabel7).addComponent(this.jLabel4)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jComboBox1, GroupLayout_PREFERRED_SIZE, 81, GroupLayout_PREFERRED_SIZE).addComponent(this.avgBlueJTextField, GroupLayout_DEFAULT_SIZE, 81, Short_MAX_VALUE).addComponent(this.avgGreenJTextField, GroupLayout_DEFAULT_SIZE, 81, Short_MAX_VALUE).addComponent(this.avgRedJTextField, GroupLayout_DEFAULT_SIZE, 81, Short_MAX_VALUE).addComponent(this.totalPixelsJTextField, GroupLayout_DEFAULT_SIZE, 81, Short_MAX_VALUE).addComponent(this.percentMatchingJTextField, GroupLayout_DEFAULT_SIZE, 81, Short_MAX_VALUE).addComponent(this.matchingPixelsJTextField, GroupLayout_DEFAULT_SIZE, 81, Short_MAX_VALUE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jLabel12).addComponent(this.jLabel13).addComponent(this.jLabel8).addComponent(this.jLabel9).addComponent(this.jLabel10).addComponent(this.jLabel11)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.minRedJTextField, GroupLayout_PREFERRED_SIZE, 82, GroupLayout_PREFERRED_SIZE).addComponent(this.maxGreenJTextField, GroupLayout_PREFERRED_SIZE, 82, GroupLayout_PREFERRED_SIZE).addComponent(this.minGreenJTextField, GroupLayout_PREFERRED_SIZE, 82, GroupLayout_PREFERRED_SIZE).addComponent(this.minBlueJTextField, GroupLayout_PREFERRED_SIZE, 82, GroupLayout_PREFERRED_SIZE).addComponent(this.maxRedJTextField, GroupLayout_PREFERRED_SIZE, 82, GroupLayout_PREFERRED_SIZE).addComponent(this.maxBlueJTextField, GroupLayout_PREFERRED_SIZE, 82, GroupLayout_PREFERRED_SIZE)).addContainerGap(18, Short_MAX_VALUE)));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel4).addComponent(this.jComboBox1, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.matchingPixelsJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel8).addComponent(this.minRedJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel2).addComponent(this.totalPixelsJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel9).addComponent(this.minGreenJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel3).addComponent(this.percentMatchingJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel10).addComponent(this.minBlueJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel5).addComponent(this.avgRedJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel11).addComponent(this.maxRedJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel6).addComponent(this.avgGreenJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.maxGreenJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel12)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel7).addComponent(this.avgBlueJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel13).addComponent(this.maxBlueJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE))));
   }
   void updateImageColorRangeResults(ImageAnalysisResults imageAnalysisResults)
   {
      Long jtemp78;
      Long jtemp79;
      Float jtemp80;
      Float jtemp81;
      ColorAverage jtemp82;
      Float jtemp83;
      ColorAverage jtemp84;
      Float jtemp85;
      ColorAverage jtemp86;
      Long jtemp87;
      ColorRange jtemp88;
      Long jtemp89;
      ColorRange jtemp90;
      Long jtemp91;
      ColorRange jtemp92;
      Long jtemp93;
      ColorRange jtemp94;
      Long jtemp95;
      ColorRange jtemp96;
      Long jtemp97;
      ColorRange jtemp98;
        ImageColorRangeResults imageColorRangeResults;
        ImageColorResults imageColorResults;
        imageColorRangeResults = imageAnalysisResults.getImageColorRangeResults();
        jtemp78 = (Long { }).jinit_Long_1(imageColorRangeResults.getMatchingPixelsChecked());
        this.matchingPixelsJTextField.setText(jtemp78.toString());
        jtemp79 = (Long { }).jinit_Long_1(imageColorRangeResults.getTotalPixelsChecked());
        this.totalPixelsJTextField.setText(jtemp79.toString());
        jtemp80 = (Float { }).jinit_Float_1(imageColorRangeResults.getPercent());
        this.percentMatchingJTextField.setText(jtemp80.toString());
        imageColorResults = imageAnalysisResults.getImageColorResults();
        jtemp82 = imageColorResults.getColorAverage();
        jtemp81 = (Float { }).jinit_Float_1(jtemp82.getAvgRed());
        this.avgRedJTextField.setText(jtemp81.toString());
        jtemp84 = imageColorResults.getColorAverage();
        jtemp83 = (Float { }).jinit_Float_1(jtemp84.getAvgGreen());
        this.avgGreenJTextField.setText(jtemp83.toString());
        jtemp86 = imageColorResults.getColorAverage();
        jtemp85 = (Float { }).jinit_Float_1(jtemp86.getAvgBlue());
        this.avgBlueJTextField.setText(jtemp85.toString());
        jtemp88 = imageColorResults.getColorRange();
        jtemp87 = (Long { }).jinit_Long_1(jtemp88.getMinRed());
        this.minRedJTextField.setText(jtemp87.toString());
        jtemp90 = imageColorResults.getColorRange();
        jtemp89 = (Long { }).jinit_Long_1(jtemp90.getMinGreen());
        this.minGreenJTextField.setText(jtemp89.toString());
        jtemp92 = imageColorResults.getColorRange();
        jtemp91 = (Long { }).jinit_Long_1(jtemp92.getMinBlue());
        this.minBlueJTextField.setText(jtemp91.toString());
        jtemp94 = imageColorResults.getColorRange();
        jtemp93 = (Long { }).jinit_Long_1(jtemp94.getMaxRed());
        this.maxRedJTextField.setText(jtemp93.toString());
        jtemp96 = imageColorResults.getColorRange();
        jtemp95 = (Long { }).jinit_Long_1(jtemp96.getMaxGreen());
        this.maxGreenJTextField.setText(jtemp95.toString());
        jtemp98 = imageColorResults.getColorRange();
        jtemp97 = (Long { }).jinit_Long_1(jtemp98.getMaxBlue());
        this.maxBlueJTextField.setText(jtemp97.toString());
   }
};


void ImageAnalysisResultsJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


