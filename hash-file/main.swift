/*******************************************************************************
 * The MIT License (MIT)
 *
 * Copyright (c) 2025, Jean-David Gadina - www.xs-labs.com
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the Software), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in
 * all copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED AS IS, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
 * THE SOFTWARE.
 ******************************************************************************/

import ArgumentParser
import Foundation

struct Options: ParsableArguments
{
    @Flag(     help: "Output hashes in uppercase." ) var uppercase = false
    @Argument( help: "The file(s) to hash."        ) var files: [ String ]
}

let options = Options.parseOrExit()

do
{
    let files = try options.files.map
    {
        try FileInfo( url: URL( fileURLWithPath: $0 ) )
    }

    files.forEach
    {
        print( "\( $0.url.path )" )
        print( "    - Size:   \( String.fromBytes( $0.size ) )" )
        print( "    - MD5:    \( options.uppercase ? $0.md5.uppercased()    : $0.md5 )" )
        print( "    - SHA1:   \( options.uppercase ? $0.sha1.uppercased()   : $0.sha1 )" )
        print( "    - SHA256: \( options.uppercase ? $0.sha256.uppercased() : $0.sha256 )" )
        print( "    - SHA384: \( options.uppercase ? $0.sha384.uppercased() : $0.sha384 )" )
        print( "    - SHA512: \( options.uppercase ? $0.sha512.uppercased() : $0.sha512 )" )
    }

    exit( EXIT_SUCCESS )
}
catch
{
    print( "Error: \( error.localizedDescription )" )
    exit( EXIT_FAILURE )
}
