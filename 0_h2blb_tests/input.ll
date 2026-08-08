define i16 @load_i16x2(ptr %source) {
    %h0 = load i16, ptr %source, align 8
    %idx1 = getelementptr inbounds i16, ptr %source, i64 1
    %h1 = load i16, ptr %idx1, align 8
    %idx2 = getelementptr inbounds i16, ptr %source, i64 2
    %h2 = load i16, ptr %idx2, align 8
    %idx3 = getelementptr inbounds i16, ptr %source, i64 3
    %h3 = load i16, ptr %idx3, align 8
    %add1 = add i16 %h1, %h0
    %add2 = add i16 %h3, %h2
    %res = add i16 %add1, %add2
    ret i16 %res
}